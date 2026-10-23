# Inventoros Object Diagram

![Inventoros object diagram](./inventoros-object-diagram.png)

Ipinapakita nito ang isang concrete runtime snapshot ng system habang
gumagawa ng sales order:

- `acme : Organization` owns the application data.
- `admin : User` is the authenticated actor.
- `scanner : Product` has the `wireless : ProductVariant`.
- `maria : Customer` places `order01 : Order`.
- `line01 : OrderItem` references the product and allocates stock from
  `stock01 : ProductLocationStock`.
- The order-created event creates `notice01 : Notification`.
- The same event dispatches `ordersHook : Webhook` and queues
  `delivery01 : WebhookDelivery`.

Ang values ay sample snapshot values pero ang object names, class names,
relationships, at fields ay naka-base sa actual Inventoros models at migrations.

Editable vector source: [inventoros-object-diagram.svg](./inventoros-object-diagram.svg).
