# Inventoros Full-System Activity Diagram

![Inventoros full-system activity diagram](./inventoros-activity-diagram.svg)

Ang activity diagram ay para sa buong Inventoros system at gumagamit ng
swimlanes upang ipakita kung sino o anong subsystem ang gumagawa ng bawat
activity:

- **User / Staff:** login, module selection, result review, at logout
- **Web / API Layer:** authentication request, dashboard, at report/API entry
- **Core Services:** authorization, catalog, inventory, order, purchasing,
  production, at report processing
- **Database / Queue:** sessions, transactions, audit logs, at background jobs
- **External Services:** SMTP at webhook delivery

Sakop ng flow ang catalog management, warehouse inventory, stock adjustments
at transfers, sales orders, purchase orders, production work orders, reports,
notifications, at integrations. Kasama rin ang decision point para sa module
selection at fork/join synchronization para sa database persistence at queued
notifications.

Editable vector source: [inventoros-activity-diagram.svg](./inventoros-activity-diagram.svg).
