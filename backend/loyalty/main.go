package main

import (
	"context"
	"log"
	"os"
	"strings"
)

func main() {
	mode := env("LOYALTY_MODE", "onchain")
	if mode != "onchain" && mode != "offchain" {
		log.Fatal("unknown ledger mode")
	}
	if mode == "offchain" {
		db, err := newOffchainStore(os.Getenv("DB_DSN"))
		if err != nil {
			log.Fatal(err)
		}
		defer db.Close()
		if err := offchainRouter(db).Run(":" + env("PORT", "8080")); err != nil {
			log.Fatal(err)
		}
		return
	}
	if strings.Contains(os.Getenv("DB_DSN"), ledgerName) {
		log.Fatal("refusing offchain database in chain mode")
	}
	cfg, err := loadConfig()
	if err != nil {
		log.Fatal(err)
	}
	database, err := newPostgresStore(cfg.DatabaseDSN)
	if err != nil {
		log.Fatalf("database: %v", err)
	}
	defer database.Close()
	chain, err := newContractChain(
		context.Background(),
		cfg.RPCURL,
		cfg.ContractAddress,
		cfg.RelayerPrivateKey,
	)
	if err != nil {
		log.Fatalf("chain: %v", err)
	}
	defer chain.Close()
	h := newHandler(chain, database, newRemoteAuthVerifier(cfg.AuthVerifyURL), cfg.InternalToken)
	log.Printf("N42 loyalty relayer listening on :%s", cfg.Port)
	if err := h.router().Run(":" + cfg.Port); err != nil {
		log.Fatal(err)
	}
}
