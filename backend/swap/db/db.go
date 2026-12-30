package db

import (
	"errors"
	"fmt"
	"time"

	"github.com/jmoiron/sqlx"
	_ "github.com/lib/pq" // PostgreSQL driver
)

// Schema DDL — 在服务启动时自动建表（幂等）
const schema = `
CREATE TABLE IF NOT EXISTS dex_orders (
    id           BIGSERIAL    PRIMARY KEY,
    order_id     VARCHAR(64)  NOT NULL UNIQUE,
    user_uuid    VARCHAR(64)  NOT NULL,
    chain        VARCHAR(32)  NOT NULL,
    token_in     VARCHAR(128) NOT NULL,
    token_out    VARCHAR(128) NOT NULL,
    symbol_in    VARCHAR(32),
    symbol_out   VARCHAR(32),
    amount_in    NUMERIC      NOT NULL,
    amount_out   NUMERIC,
    source       VARCHAR(32),
    tx_hash      VARCHAR(128),
    status       SMALLINT     DEFAULT 0,
    created_at   BIGINT       NOT NULL,
    updated_at   BIGINT       NOT NULL
);
ALTER TABLE dex_orders ADD COLUMN IF NOT EXISTS swap_data TEXT NOT NULL DEFAULT '';
CREATE UNIQUE INDEX IF NOT EXISTS idx_dex_wallet_transaction ON dex_orders(chain,tx_hash)
 WHERE swap_data<>'' AND tx_hash IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_dex_orders_user
    ON dex_orders(user_uuid, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_dex_orders_pending ON dex_orders(id) WHERE status=1;

CREATE TABLE IF NOT EXISTS dex_limit_orders (
    id           BIGSERIAL    PRIMARY KEY,
    order_id     VARCHAR(64)  NOT NULL UNIQUE,
    user_uuid    VARCHAR(64)  NOT NULL,
    chain        VARCHAR(32)  NOT NULL,
    token_in     VARCHAR(128) NOT NULL,
    token_out    VARCHAR(128) NOT NULL,
    symbol_in    VARCHAR(32),
    symbol_out   VARCHAR(32),
    amount_in    NUMERIC      NOT NULL,
    limit_price  NUMERIC      NOT NULL,
    expires_at   BIGINT       NOT NULL,
    status       SMALLINT     DEFAULT 0,
    tx_hash      VARCHAR(128),
    created_at   BIGINT       NOT NULL,
    updated_at   BIGINT       NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_dex_limit_orders_user
    ON dex_limit_orders(user_uuid, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_dex_limit_orders_active
    ON dex_limit_orders(status) WHERE status = 0;

CREATE TABLE IF NOT EXISTS price_alerts (
    id            BIGSERIAL    PRIMARY KEY,
    alert_id      VARCHAR(64)  NOT NULL UNIQUE,
    user_uuid     VARCHAR(64)  NOT NULL,
    symbol        VARCHAR(32)  NOT NULL,
    coin_gecko_id VARCHAR(64)  NOT NULL,
    direction     VARCHAR(8)   NOT NULL,
    target_price  NUMERIC      NOT NULL,
    enabled       BOOLEAN      NOT NULL DEFAULT TRUE,
    triggered     BOOLEAN      NOT NULL DEFAULT FALSE,
    trigger_price NUMERIC,
    triggered_at  BIGINT,
    created_at    BIGINT       NOT NULL,
    updated_at    BIGINT       NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_price_alerts_user
    ON price_alerts(user_uuid, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_price_alerts_active
    ON price_alerts(enabled, triggered) WHERE enabled AND NOT triggered;
`

// DB 封装 sqlx.DB，提供 CRUD 操作
type DB struct {
	db *sqlx.DB
}

// New 创建数据库连接并初始化表结构
func New(dsn string) (*DB, error) {
	conn, err := sqlx.Connect("postgres", dsn)
	if err != nil {
		return nil, fmt.Errorf("db connect: %w", err)
	}
	conn.SetMaxOpenConns(20)
	conn.SetMaxIdleConns(5)
	conn.SetConnMaxLifetime(30 * time.Minute)

	if _, err = conn.Exec(schema); err != nil {
		return nil, fmt.Errorf("db init schema: %w", err)
	}
	return &DB{db: conn}, nil
}

// Order 对应数据库行（导出供 handlers / monitor 使用）
type Order struct {
	SwapData  string `db:"swap_data"`
	ID        int64  `db:"id"`
	OrderID   string `db:"order_id"`
	UserUUID  string `db:"user_uuid"`
	Chain     string `db:"chain"`
	TokenIn   string `db:"token_in"`
	TokenOut  string `db:"token_out"`
	SymbolIn  string `db:"symbol_in"`
	SymbolOut string `db:"symbol_out"`
	AmountIn  string `db:"amount_in"`
	AmountOut string `db:"amount_out"`
	Source    string `db:"source"`
	TxHash    string `db:"tx_hash"`
	Status    int    `db:"status"`
	CreatedAt int64  `db:"created_at"`
	UpdatedAt int64  `db:"updated_at"`
}

// LimitOrder 限价单数据库模型
// Status: 0=active, 1=triggered, 2=executed, 3=cancelled, 4=expired
type LimitOrder struct {
	ID         int64  `db:"id"`
	OrderID    string `db:"order_id"`
	UserUUID   string `db:"user_uuid"`
	Chain      string `db:"chain"`
	TokenIn    string `db:"token_in"`
	TokenOut   string `db:"token_out"`
	SymbolIn   string `db:"symbol_in"`
	SymbolOut  string `db:"symbol_out"`
	AmountIn   string `db:"amount_in"`
	LimitPrice string `db:"limit_price"`
	ExpiresAt  int64  `db:"expires_at"`
	Status     int    `db:"status"`
	TxHash     string `db:"tx_hash"`
	CreatedAt  int64  `db:"created_at"`
	UpdatedAt  int64  `db:"updated_at"`
}

const (
	LimitStatusActive    = 0
	LimitStatusTriggered = 1
	LimitStatusExecuted  = 2
	LimitStatusCancelled = 3
	LimitStatusExpired   = 4
)

// InsertLimitOrder 创建限价单（status=0 active）
func (d *DB) InsertLimitOrder(
	orderID, userUUID, chain,
	tokenIn, tokenOut, symbolIn, symbolOut,
	amountIn, limitPrice string, expiresAt int64,
) error {
	now := time.Now().Unix()
	_, err := d.db.Exec(`
		INSERT INTO dex_limit_orders
			(order_id, user_uuid, chain, token_in, token_out,
			 symbol_in, symbol_out, amount_in, limit_price, expires_at,
			 status, created_at, updated_at)
		VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,0,$11,$11)`,
		orderID, userUUID, chain, tokenIn, tokenOut,
		symbolIn, symbolOut, amountIn, limitPrice, expiresAt,
		now,
	)
	return err
}

// CancelLimitOrder 取消限价单（仅 active 状态可取消）
func (d *DB) CancelLimitOrder(orderID, userUUID string) error {
	now := time.Now().Unix()
	res, err := d.db.Exec(`
		UPDATE dex_limit_orders
		SET status=$1, updated_at=$2
		WHERE order_id=$3 AND user_uuid=$4 AND status=0`,
		LimitStatusCancelled, now, orderID, userUUID,
	)
	if err != nil {
		return err
	}
	n, _ := res.RowsAffected()
	if n == 0 {
		return fmt.Errorf("limit order not found or not cancellable")
	}
	return nil
}

// ListActiveLimitOrders 获取所有活跃限价单（供价格监控使用）
func (d *DB) ListActiveLimitOrders() ([]*LimitOrder, error) {
	var orders []*LimitOrder
	err := d.db.Select(&orders, `
		SELECT id, order_id, user_uuid, chain, token_in, token_out, symbol_in, symbol_out,
          amount_in, limit_price, expires_at, COALESCE(tx_hash,'') AS tx_hash, status, created_at, updated_at
        FROM dex_limit_orders
		WHERE status = 0
		ORDER BY created_at ASC
		LIMIT 5000`)
	return orders, err
}

// ListUserLimitOrders 查询用户限价单（分页）
func (d *DB) ListUserLimitOrders(userUUID string, page, size int) ([]*LimitOrder, error) {
	if page < 1 {
		page = 1
	}
	if size < 1 || size > 100 {
		size = 20
	}
	offset := (page - 1) * size
	var orders []*LimitOrder
	err := d.db.Select(&orders, `
		SELECT id, order_id, user_uuid, chain, token_in, token_out, symbol_in, symbol_out,
          amount_in, limit_price, expires_at, COALESCE(tx_hash,'') AS tx_hash, status, created_at, updated_at
        FROM dex_limit_orders
		WHERE user_uuid=$1
		ORDER BY created_at DESC
		LIMIT $2 OFFSET $3`,
		userUUID, size, offset,
	)
	return orders, err
}

// UpdateLimitOrderStatus 更新限价单状态
func (d *DB) UpdateLimitOrderStatus(orderID string, status int, txHash string) error {
	now := time.Now().Unix()
	_, err := d.db.Exec(`
		UPDATE dex_limit_orders
		SET status=$1, tx_hash=$2, updated_at=$3
		WHERE order_id=$4`,
		status, txHash, now, orderID,
	)
	return err
}

// ExpireStaleOrders 批量过期超时的限价单
func (d *DB) ExpireStaleOrders() (int64, error) {
	now := time.Now().Unix()
	res, err := d.db.Exec(`
		UPDATE dex_limit_orders
		SET status=$1, updated_at=$2
		WHERE status=0 AND expires_at < $3`,
		LimitStatusExpired, now, now,
	)
	if err != nil {
		return 0, err
	}
	return res.RowsAffected()
}

// InsertOrder 插入报价订单（status=0）
func (d *DB) InsertOrder(
	orderID, userUUID, chain,
	tokenIn, tokenOut, symbolIn, symbolOut,
	amountIn, amountOut, source string,
) error {
	now := time.Now().Unix()
	_, err := d.db.Exec(`
		INSERT INTO dex_orders
			(order_id, user_uuid, chain, token_in, token_out,
			 symbol_in, symbol_out, amount_in, amount_out, source,
			 status, created_at, updated_at)
		VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,0,$11,$11)`,
		orderID, userUUID, chain, tokenIn, tokenOut,
		symbolIn, symbolOut, amountIn, amountOut, source,
		now,
	)
	return err
}

func (d *DB) SaveWalletQuote(o Order) error {
	_, err := d.db.Exec(`INSERT INTO dex_orders
 (order_id,user_uuid,chain,token_in,token_out,symbol_in,symbol_out,amount_in,amount_out,source,swap_data,status,created_at,updated_at)
 VALUES ($1,$2,'ETH',$3,$4,$5,$6,$7,$8,'Uniswap V3',$9,0,$10,$10)`,
		o.OrderID, o.UserUUID, o.TokenIn, o.TokenOut, o.SymbolIn, o.SymbolOut, o.AmountIn, o.AmountOut, o.SwapData, o.CreatedAt)
	return err
}

var ErrAlreadyCommitted = errors.New("order already committed")

// UpdateTxHash binds the first submission only, even across concurrent requests.
func (d *DB) UpdateTxHash(orderID, txHash string) error {
	result, err := d.db.Exec(`
 UPDATE dex_orders SET tx_hash=$1, status=1, updated_at=$2
 WHERE order_id=$3 AND status=0 AND COALESCE(tx_hash,'')=''`, txHash, time.Now().Unix(), orderID)
	if err != nil {
		return err
	}
	n, err := result.RowsAffected()
	if err == nil && n == 0 {
		return ErrAlreadyCommitted
	}
	return err
}

const ReceiptBatchSize = 16

func (d *DB) PendingAfter(id int64) ([]Order, error) {
	var orders []Order
	err := d.db.Select(&orders, `SELECT id,order_id,chain,tx_hash FROM dex_orders
 WHERE status=1 AND id>$1 AND tx_hash IS NOT NULL AND tx_hash<>''
 ORDER BY id LIMIT $2`, id, ReceiptBatchSize)
	return orders, err
}

// UpdateStatus 更新订单状态（2=confirmed / 3=failed）
func (d *DB) UpdateStatus(orderID string, status int) error {
	now := time.Now().Unix()
	_, err := d.db.Exec(`
		UPDATE dex_orders
		SET status=$1, updated_at=$2
		WHERE order_id=$3 AND status=1`,
		status, now, orderID,
	)
	return err
}

// GetOrder 通过 orderID 查询单条记录
func (d *DB) GetOrder(orderID string) (*Order, error) {
	var o Order
	if err := d.db.Get(&o,
		`SELECT id, order_id, user_uuid, chain, token_in, token_out, symbol_in, symbol_out,
          amount_in, amount_out, source, swap_data, COALESCE(tx_hash,'') AS tx_hash, status, created_at, updated_at
        FROM dex_orders WHERE order_id=$1`, orderID); err != nil {
		return nil, err
	}
	return &o, nil
}

// ListOrders 查询用户历史记录（分页）
func (d *DB) ListOrders(userUUID string, page, size int) ([]*Order, error) {
	if page < 1 {
		page = 1
	}
	if size < 1 || size > 100 {
		size = 20
	}
	offset := (page - 1) * size
	var orders []*Order
	err := d.db.Select(&orders, `
		SELECT id, order_id, user_uuid, chain, token_in, token_out, symbol_in, symbol_out,
          amount_in, amount_out, source, COALESCE(tx_hash,'') AS tx_hash, status, created_at, updated_at
        FROM dex_orders
		WHERE user_uuid=$1
		ORDER BY created_at DESC
		LIMIT $2 OFFSET $3`,
		userUUID, size, offset,
	)
	return orders, err
}

// ─── 价格预警（docs/BACKEND_REQUIREMENTS.md §五）───────────────────────────────

// PriceAlert 价格预警数据库模型。
// 一次性语义：触发后 triggered=true 不再重复触发；重新启用（enabled 置回 true
// 且 UpsertPriceAlert 更新目标价）时复位 triggered。
type PriceAlert struct {
	ID           int64   `db:"id"`
	AlertID      string  `db:"alert_id"`
	UserUUID     string  `db:"user_uuid"`
	Symbol       string  `db:"symbol"`
	CoinGeckoID  string  `db:"coin_gecko_id"`
	Direction    string  `db:"direction"` // "above" | "below"
	TargetPrice  string  `db:"target_price"`
	Enabled      bool    `db:"enabled"`
	Triggered    bool    `db:"triggered"`
	TriggerPrice *string `db:"trigger_price"`
	TriggeredAt  *int64  `db:"triggered_at"`
	CreatedAt    int64   `db:"created_at"`
	UpdatedAt    int64   `db:"updated_at"`
}

// UpsertPriceAlert 创建或更新价格预警（按 alert_id 幂等）。
// 更新路径会复位 triggered/trigger_price/triggered_at——语义是"重新武装"。
func (d *DB) UpsertPriceAlert(
	alertID, userUUID, symbol, coinGeckoID, direction, targetPrice string,
	enabled bool,
) error {
	now := time.Now().Unix()
	res, err := d.db.Exec(`
		INSERT INTO price_alerts
		    (alert_id, user_uuid, symbol, coin_gecko_id, direction,
		     target_price, enabled, triggered, created_at, updated_at)
		VALUES ($1,$2,$3,$4,$5,$6,$7,FALSE,$8,$8)
		ON CONFLICT (alert_id) DO UPDATE SET
		    symbol        = EXCLUDED.symbol,
		    coin_gecko_id = EXCLUDED.coin_gecko_id,
		    direction     = EXCLUDED.direction,
		    target_price  = EXCLUDED.target_price,
		    enabled       = EXCLUDED.enabled,
		    triggered     = FALSE,
		    trigger_price = NULL,
		    triggered_at  = NULL,
		    updated_at    = EXCLUDED.updated_at
		WHERE price_alerts.user_uuid = EXCLUDED.user_uuid`,
		alertID, userUUID, symbol, coinGeckoID, direction,
		targetPrice, enabled, now,
	)
	if err != nil {
		return err
	}
	// alert_id 全局唯一;若被别的 uuid 占用,ON CONFLICT 的 WHERE 不满足
	// → 0 行受影响、err=nil。返回明确错误而非静默"成功"(复审 P1-4a)。
	if n, _ := res.RowsAffected(); n == 0 {
		return fmt.Errorf("alert_id already owned by another user")
	}
	return nil
}

// ListPriceAlerts 查询用户全部预警
func (d *DB) ListPriceAlerts(userUUID string) ([]*PriceAlert, error) {
	var alerts []*PriceAlert
	err := d.db.Select(&alerts, `
		SELECT * FROM price_alerts
		WHERE user_uuid=$1
		ORDER BY created_at DESC
		LIMIT 200`, userUUID)
	return alerts, err
}

// DeletePriceAlert 删除预警（校验归属）
func (d *DB) DeletePriceAlert(alertID, userUUID string) error {
	res, err := d.db.Exec(`
		DELETE FROM price_alerts WHERE alert_id=$1 AND user_uuid=$2`,
		alertID, userUUID)
	if err != nil {
		return err
	}
	if n, _ := res.RowsAffected(); n == 0 {
		return fmt.Errorf("alert not found or not owned")
	}
	return nil
}

// ListActivePriceAlerts 监控循环用：全部启用且未触发的预警
func (d *DB) ListActivePriceAlerts() ([]*PriceAlert, error) {
	var alerts []*PriceAlert
	err := d.db.Select(&alerts, `
		SELECT * FROM price_alerts
		WHERE enabled AND NOT triggered
		ORDER BY created_at ASC
		LIMIT 10000`)
	return alerts, err
}

// MarkPriceAlertTriggered 标记触发（记录触发时价格与时间）
func (d *DB) MarkPriceAlertTriggered(
	alertID, triggerPrice, expectTarget, expectDirection string,
) (bool, error) {
	now := time.Now().Unix()
	// 乐观并发:仅当行仍是 tick 读到的那份快照(同 target/direction)才标记,
	// 否则说明用户刚 upsert 了新目标价并复位 triggered——不能按旧目标消费掉
	// 新武装的预警(复审 P1-4c)。RowsAffected 决定是否通知。
	res, err := d.db.Exec(`
		UPDATE price_alerts
		SET triggered=TRUE, trigger_price=$2, triggered_at=$3, updated_at=$3
		WHERE alert_id=$1 AND NOT triggered
		  AND target_price=$4 AND direction=$5`,
		alertID, triggerPrice, now, expectTarget, expectDirection)
	if err != nil {
		return false, err
	}
	n, _ := res.RowsAffected()
	return n > 0, nil
}

// ListTriggeredPriceAlertsSince App 前台轮询用：某用户 since 之后触发的预警
func (d *DB) ListTriggeredPriceAlertsSince(userUUID string, since int64) ([]*PriceAlert, error) {
	var alerts []*PriceAlert
	err := d.db.Select(&alerts, `
		SELECT * FROM price_alerts
		WHERE user_uuid=$1 AND triggered AND triggered_at > $2
		ORDER BY triggered_at DESC
		LIMIT 100`, userUUID, since)
	return alerts, err
}
