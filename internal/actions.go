package internal

import (
	"context"

	"github.com/izenadns/izena-connector-interface/connector"
)

func (c *Client) RectifyZone(ctx context.Context, zoneID string) error {
	return connector.ErrUnsupported
}
func (c *Client) NotifyZone(ctx context.Context, zoneID string) error {
	return connector.ErrUnsupported
}
func (c *Client) AxfrZone(ctx context.Context, zoneID string) error {
	return connector.ErrUnsupported
}

// InvalidateZoneCache remains disabled until whole-zone invalidation is
// safe to repeat and the operation is scoped in scopeHTTP.
func (c *Client) InvalidateZoneCache(ctx context.Context, apex string) error {
	return connector.ErrUnsupported
}
