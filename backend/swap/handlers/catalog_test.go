package handlers

import (
	"context"
	"io"
	"net/http"
	"strings"
	"testing"
)

type catalogTransport func(*http.Request) (*http.Response, error)

func (f catalogTransport) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }

func TestRemoteCatalog(t *testing.T) {
	old := httpClient
	t.Cleanup(func() { httpClient = old; catalogs.Delete("ETH"); catalogs.Delete("BASE") })
	calls := 0
	httpClient = &http.Client{Transport: catalogTransport(func(r *http.Request) (*http.Response, error) {
		calls++
		status := 200
		if calls > 1 {
			status = 503
		}
		body := `{"tokens":[{"chainId":1,"address":"0x1111111111111111111111111111111111111111","symbol":"ONE","decimals":6},{"chainId":1,"address":"invalid","symbol":"BAD"},{"chainId":8453,"address":"0x2222222222222222222222222222222222222222","symbol":"TWO"}]}`
		return &http.Response{StatusCode: status, Body: io.NopCloser(strings.NewReader(body))}, nil
	})}
	for i := 0; i < 2; i++ {
		list := catalogList(context.Background(), "ETH")
		if len(list) != 1 || list[0].Symbol != "ONE" || list[0].Decimals != 6 {
			t.Fatalf("unexpected list %v", list)
		}
	}
	for i := 0; i < 2; i++ {
		if catalogList(context.Background(), "BASE") != nil {
			t.Fatal("accepted non-200 list")
		}
	}
	if calls != 2 {
		t.Fatalf("fetches: %d", calls)
	}
}
