# Inventoros Full-System Interaction Overview Diagram

![Inventoros interaction overview diagram](./inventoros-interaction-overview-diagram.svg)

Ang diagram na ito ay para sa **buong Inventoros system**, hindi lamang sa
order fulfillment. Ipinapakita nito ang major interaction flows:

- **Authenticate & Authorize** — login, 2FA, roles, at permissions
- **Manage Catalog** — products, variants, at categories
- **Manage Warehouses** — locations, transfers, at warehouse access
- **Purchase & Receive** — suppliers, purchase orders, at receiving
- **Sell & Fulfill** — orders, returns, at customers
- **Adjust / Approve** — stock adjustments at order review
- **Reserve & Process** — allocation at order status updates
- **Execute Production** — work orders, BOM, at component consumption
- **Track Stock** — batches, serials, at reconciliation
- **Build Reports** — filters, saved templates, at CSV export
- **Notify & Integrate** — queue, email, at webhooks
- **Persist & Audit** — database transactions at activity logs

Ang `«ref»` nodes ay interaction references na kumakatawan sa mas detalyadong
sequence/activity diagrams ng bawat step. Ang diagram ay nakaayon sa
authentication, catalog, inventory, order, queue, at notification capabilities
ng Inventoros.

Editable vector source: [inventoros-interaction-overview-diagram.svg](./inventoros-interaction-overview-diagram.svg).
