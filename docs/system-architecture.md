# Inventoros System Architecture

![Inventoros System Architecture](./system-architecture.svg)

Ang image diagram ay nakabatay sa kasalukuyang stack ng application:

- **Frontend:** Vue 3, Inertia.js, Tailwind CSS, at Vite
- **Application:** Laravel 13 at PHP 8.3+
- **Interfaces:** web routes, REST API, GraphQL API, at Sanctum authentication
- **Data:** SQLite by default, na may optional PostgreSQL/MySQL support
- **Async processing:** database queue by default, optional Redis, worker, at scheduler
- **Integrations:** SMTP/Mailpit, email providers, webhooks, at plugins
- **Operations:** Docker, Artisan commands, migrations, activity logs, Sentry, at automated tests

Ang architecture image ay self-contained SVG at may inline icons, kaya puwede itong
buksan, i-zoom, o i-export nang hindi nangangailangan ng external icon library.
