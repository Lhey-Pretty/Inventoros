# Inventoros Composite Structure Diagram

![Inventoros composite structure diagram](./inventoros-composite-diagram.png)

Ipinapakita ng diagram ang internal structure ng Inventoros application:

- **Public ports:** web, REST API, GraphQL, at MCP
- **Business parts:** authentication/admin, catalog, sales, stock, at production
- **Infrastructure parts:** database, event services, asynchronous queue, at webhooks
- **External collaborators:** browser/API client, SMTP provider, at external webhook subscriber

Ang parts ay naka-base sa aktuwal na services, models, observers, listeners, at
jobs sa `app/`, kabilang ang `OrderService`, `ProductService`,
`NotificationService`, `WebhookService`, Eloquent persistence, at queued
webhook/email processing.

Editable vector source: [inventoros-composite-diagram.svg](./inventoros-composite-diagram.svg).
