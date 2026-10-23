# Inventoros Component Diagram

![Inventoros component diagram](./inventoros-component-diagram.svg)

Ipinapakita ng component diagram ang pangunahing software components ng
Inventoros at ang dependencies sa pagitan ng mga ito:

- **Presentation:** Vue 3 pages/components at Inertia web routes
- **API Layer:** REST controllers, GraphQL queries/mutations, at Sanctum
- **Inventory Services:** products, stock, warehouses, barcode, at adjustments
- **Sales:** orders, returns, at purchasing
- **Authentication & Admin:** users, roles, permissions, at organization settings
- **Production:** work orders, assemblies/BOM, at component consumption
- **Persistence:** Eloquent models, migrations, transactions, at supported databases
- **Events:** notifications, activity logs, observers, at hooks
- **Async Processing:** queue workers, email jobs, at webhook delivery jobs
- **Integrations:** SMTP notifications at signed HTTP webhooks

Editable vector source: [inventoros-component-diagram.svg](./inventoros-component-diagram.svg).
