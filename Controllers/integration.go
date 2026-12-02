package main

import (
	"bytes"
	"net/http"
)

type MoonGateClient struct {
	BaseURL string
}

func NewMoonGateClient(url string) *MoonGateClient {
	return &MoonGateClient{BaseURL: url}
}

func (c *MoonGateClient) SendPayload(payload []byte) (*http.Response, error) {
	return http.Post(c.BaseURL+"/bridge/go", "application/json", bytes.NewBuffer(payload))
}