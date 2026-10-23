# Inventoros Timing Diagram

![Inventoros timing diagram](./inventoros-timing-diagram.png)

Ang diagram ay naka-connect sa major workflows ng Inventoros, hindi lamang sa
`OrderService::create()`:

Ang mga text sa loob ng bawat waveform ay ang aktuwal na **states**. Ang
pag-akyat/pagbaba ng stepped line o ang pag-cross ng dalawang linya ay
nangangahulugang lumipat ang component mula sa isang state papunta sa
sumunod na state.

1. **Authentication/admin:** login, verification, authorization, settings,
   roles, at activity logging.
2. **Catalog:** product creation/editing, variants, publication, at search.
3. **Purchasing:** purchase-order draft, sending, receiving, at stock update.
4. **Sales:** pending, processing, packed, shipped, at delivered order states.
5. **Inventory:** locking, adjustment, allocation, at reconciliation ng stock.
6. **Production:** work-order execution, component consumption, at completion.
7. **Integrations:** in-app/email notifications, queued jobs, webhooks, at
   delivery/retry processing.

Ang `OrderService::create()` ay isa lamang sa mga source ng transitions sa
diagram; ang ibang sections ay kumakatawan sa controllers, services,
observers, jobs, at listeners na ginagamit ng system.

Available ang editable vector source sa
[inventoros-timing-diagram.svg](./inventoros-timing-diagram.svg).
