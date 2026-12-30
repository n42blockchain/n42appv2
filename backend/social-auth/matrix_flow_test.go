package main

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestMatrixAccountBinding(t *testing.T) {
	id := &ProviderIdentity{Provider: "github", UID: "42"}
	local := deriveLocalpart(id)
	for _, existing := range []bool{false, true} {
		for _, mode := range []string{"valid", "different", "missing"} {
			srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
				if r.Method == "GET" {
					writeJSON(w, 200, map[string]string{"nonce": "fixture"})
					return
				}
				if r.URL.Path == "/_synapse/admin/v1/register" && existing {
					writeJSON(w, 400, map[string]string{"errcode": "M_USER_IN_USE"})
					return
				}
				var body struct {
					Username   string
					Identifier struct{ User string }
				}
				if json.NewDecoder(r.Body).Decode(&body) != nil || (!existing && body.Username != local) || (existing && body.Identifier.User != local) {
					t.Error("unexpected Matrix identity")
					w.WriteHeader(400)
					return
				}
				response := map[string]string{"user_id": "@" + local + ":fixture", "device_id": "fixture", "access_token": "fixture"}
				if mode == "different" {
					response["user_id"] = "@another:fixture"
				}
				if mode == "missing" {
					delete(response, "access_token")
				}
				writeJSON(w, 200, response)
			}))
			result, err := issueMatrixAccount(&Config{MatrixHomeserver: srv.URL, MatrixPasswordSecret: "fixture", MatrixSharedSecret: "fixture"}, id)
			srv.Close()
			if (err == nil) != (mode == "valid") || (err != nil && result != nil) {
				t.Errorf("existing=%v mode=%s", existing, mode)
			}
		}
	}
}
