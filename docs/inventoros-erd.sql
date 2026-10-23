-- Generated from database/migrations.
SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE `activity_logs` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `user_agent` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_activity_logs_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_activity_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `customers` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `code` VARCHAR(255) NOT NULL,
  `company_name` VARCHAR(255) NOT NULL,
  `contact_name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(255) NOT NULL,
  `billing_address` TEXT NOT NULL,
  `billing_city` VARCHAR(255) NOT NULL,
  `billing_state` VARCHAR(255) NOT NULL,
  `billing_zip_code` VARCHAR(255) NOT NULL,
  `billing_country` VARCHAR(255) NOT NULL,
  `shipping_address` TEXT NOT NULL,
  `shipping_city` VARCHAR(255) NOT NULL,
  `shipping_state` VARCHAR(255) NOT NULL,
  `shipping_zip_code` VARCHAR(255) NOT NULL,
  `shipping_country` VARCHAR(255) NOT NULL,
  `tax_id` VARCHAR(255) NOT NULL,
  `payment_terms` VARCHAR(255) NOT NULL,
  `credit_limit` DECIMAL(12,2) NOT NULL,
  `currency` VARCHAR(3) NOT NULL,
  `notes` TEXT NOT NULL,
  `metadata` JSON NOT NULL,
  `is_active` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_customers_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `data_exports` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `type` VARCHAR(255) NOT NULL,
  `disk` VARCHAR(255) NOT NULL,
  `path` VARCHAR(255) NOT NULL,
  `filters` JSON NOT NULL,
  `status` VARCHAR(255) NOT NULL,
  `error` TEXT NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_data_exports_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_data_exports_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `email_logs` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `type` VARCHAR(255) NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `error_message` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_email_logs_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_email_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `notifications` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `type` VARCHAR(255) NOT NULL,
  `message` TEXT NOT NULL,
  `data` JSON NOT NULL,
  `priority` VARCHAR(255) NOT NULL,
  CONSTRAINT `fk_notifications_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_notifications_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `order_item_batch_allocations` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `order_item_id` BIGINT UNSIGNED NOT NULL,
  `product_batch_id` BIGINT UNSIGNED NOT NULL,
  `quantity` INT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_order_item_batch_allocations_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_order_item_batch_allocations_order_item_id` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`),
  CONSTRAINT `fk_order_item_batch_allocations_product_batch_id` FOREIGN KEY (`product_batch_id`) REFERENCES `product_batches` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `order_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `order_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `product_name` VARCHAR(255) NOT NULL,
  `quantity` INT NOT NULL,
  `unit_price` DECIMAL(10,2) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  `tax` DECIMAL(10,2) NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `metadata` JSON NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `product_variant_id` BIGINT UNSIGNED NULL,
  CONSTRAINT `fk_order_items_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `fk_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_order_items_product_variant_id` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `orders` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `order_number` VARCHAR(255) NOT NULL,
  `source` VARCHAR(255) NOT NULL,
  `customer_email` VARCHAR(255) NOT NULL,
  `customer_address` TEXT NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `subtotal` DECIMAL(10,2) NOT NULL,
  `tax` DECIMAL(10,2) NOT NULL,
  `shipping` DECIMAL(10,2) NOT NULL,
  `total` DECIMAL(10,2) NOT NULL,
  `currency` VARCHAR(3) NOT NULL,
  `order_date` TIMESTAMP NOT NULL,
  `shipped_at` TIMESTAMP NOT NULL,
  `delivered_at` TIMESTAMP NOT NULL,
  `notes` TEXT NOT NULL,
  `metadata` JSON NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `approval_status` VARCHAR(50) NOT NULL,
  `approved_by` BIGINT UNSIGNED NOT NULL,
  `approved_at` TIMESTAMP NOT NULL,
  `approval_notes` TEXT NOT NULL,
  `customer_id` BIGINT UNSIGNED NOT NULL,
  `warehouse_id` BIGINT UNSIGNED NOT NULL,
  CONSTRAINT `fk_orders_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_orders_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_orders_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_orders_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  CONSTRAINT `fk_orders_warehouse_id` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `organizations` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  `default_currency` VARCHAR(3) NOT NULL,
  `supported_currencies` JSON NOT NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(255) NOT NULL,
  `zip_code` VARCHAR(255) NOT NULL,
  `country` VARCHAR(255) NOT NULL,
  `timezone` VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE `permission_sets` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `permissions` JSON NOT NULL,
  `position` INT NOT NULL,
  CONSTRAINT `fk_permission_sets_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `personal_access_tokens` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `tokenable_type` VARCHAR(255) NOT NULL,
  `tokenable_id` BIGINT UNSIGNED NOT NULL,
  `name` TEXT NOT NULL,
  `token` VARCHAR(64) NOT NULL,
  `abilities` TEXT NOT NULL,
  `last_used_at` TIMESTAMP NOT NULL,
  `expires_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE `plugins` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `slug` VARCHAR(255) NOT NULL,
  `activated_at` TIMESTAMP NOT NULL,
  `deactivated_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE `product_batches` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `batch_number` VARCHAR(255) NOT NULL,
  `quantity` INT NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_product_batches_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_product_batches_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_components` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `parent_product_id` BIGINT UNSIGNED NOT NULL,
  `component_product_id` BIGINT UNSIGNED NOT NULL,
  `quantity` DECIMAL(10,2) NOT NULL,
  `sort_order` INT NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_product_components_parent_product_id` FOREIGN KEY (`parent_product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_product_components_component_product_id` FOREIGN KEY (`component_product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_location_stocks` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `location_id` BIGINT UNSIGNED NOT NULL,
  `quantity` INT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_product_location_stocks_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_product_location_stocks_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_product_location_stocks_location_id` FOREIGN KEY (`location_id`) REFERENCES `product_locations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_locations` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `code` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `is_active` BOOLEAN NOT NULL DEFAULT TRUE,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  `warehouse_id` BIGINT UNSIGNED NOT NULL,
  CONSTRAINT `fk_product_locations_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_product_locations_warehouse_id` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_options` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  CONSTRAINT `fk_product_options_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_serials` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `serial_number` VARCHAR(255) NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `order_item_id` BIGINT UNSIGNED NULL,
  CONSTRAINT `fk_product_serials_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_product_serials_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_product_serials_order_item_id` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_supplier` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `supplier_id` BIGINT UNSIGNED NOT NULL,
  `cost_price` DECIMAL(10,2) NOT NULL,
  `supplier_sku` VARCHAR(255) NOT NULL,
  `lead_time_days` INT NOT NULL,
  `minimum_order_quantity` INT NOT NULL,
  `is_primary` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_product_supplier_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_product_supplier_supplier_id` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `product_variants` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `sku` VARCHAR(255) NOT NULL,
  `barcode` VARCHAR(255) NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `min_stock` INT NOT NULL,
  `image` VARCHAR(255) NOT NULL,
  `requires_shipping` BOOLEAN NOT NULL,
  `position` INT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_product_variants_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_product_variants_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `products` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `category_id` BIGINT UNSIGNED NULL,
  `location_id` BIGINT UNSIGNED NULL,
  `sku` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `price` DECIMAL(10,2) NOT NULL DEFAULT 0,
  `cost` DECIMAL(10,2) NULL,
  `stock` INT NOT NULL DEFAULT 0,
  `min_stock` INT NOT NULL DEFAULT 0,
  `max_stock` INT NULL,
  `barcode` VARCHAR(255) NULL,
  `is_active` BOOLEAN NOT NULL DEFAULT TRUE,
  `metadata` JSON NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  `deleted_at` TIMESTAMP NULL,
  `currency` VARCHAR(3) NOT NULL,
  `price_in_currencies` JSON NOT NULL,
  `notes` TEXT NOT NULL,
  `images` JSON NOT NULL,
  `has_variants` BOOLEAN NOT NULL,
  `reorder_point` INT UNSIGNED NOT NULL,
  `reorder_quantity` INT UNSIGNED NOT NULL,
  `tracking_type` VARCHAR(10) NOT NULL,
  `type` VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE `purchase_order_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `purchase_order_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `sku` VARCHAR(255) NOT NULL,
  `supplier_sku` VARCHAR(255) NOT NULL,
  `quantity_received` INT NOT NULL,
  `subtotal` DECIMAL(12,2) NOT NULL,
  `tax` DECIMAL(12,2) NOT NULL,
  `total` DECIMAL(12,2) NOT NULL,
  `notes` TEXT NOT NULL,
  `metadata` JSON NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_purchase_order_items_purchase_order_id` FOREIGN KEY (`purchase_order_id`) REFERENCES `purchase_orders` (`id`),
  CONSTRAINT `fk_purchase_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `purchase_orders` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `supplier_id` BIGINT UNSIGNED NOT NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `po_number` VARCHAR(255) NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `subtotal` DECIMAL(12,2) NOT NULL,
  `tax` DECIMAL(12,2) NOT NULL,
  `shipping` DECIMAL(12,2) NOT NULL,
  `total` DECIMAL(12,2) NOT NULL,
  `currency` VARCHAR(3) NOT NULL,
  `notes` TEXT NOT NULL,
  `metadata` JSON NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_purchase_orders_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_purchase_orders_supplier_id` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`),
  CONSTRAINT `fk_purchase_orders_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `return_order_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `return_order_id` BIGINT UNSIGNED NOT NULL,
  `order_item_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `quantity` INT NOT NULL,
  `condition` VARCHAR(50) NOT NULL,
  `restock` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_return_order_items_return_order_id` FOREIGN KEY (`return_order_id`) REFERENCES `return_orders` (`id`),
  CONSTRAINT `fk_return_order_items_order_item_id` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`),
  CONSTRAINT `fk_return_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `return_orders` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `order_id` BIGINT UNSIGNED NOT NULL,
  `return_number` VARCHAR(255) NOT NULL,
  `type` VARCHAR(50) NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `reason` TEXT NOT NULL,
  `notes` TEXT NOT NULL,
  `refund_amount` DECIMAL(10,2) NOT NULL,
  `processed_by` BIGINT UNSIGNED NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_return_orders_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_return_orders_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `fk_return_orders_processed_by` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `role_permission_set` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `role_id` BIGINT UNSIGNED NOT NULL,
  `permission_set_id` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_role_permission_set_role_id` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `fk_role_permission_set_permission_set_id` FOREIGN KEY (`permission_set_id`) REFERENCES `permission_sets` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `role_user` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `role_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_role_user_role_id` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  CONSTRAINT `fk_role_user_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `roles` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `permissions` JSON NOT NULL,
  `is_system` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_roles_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `saved_reports` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `data_source` VARCHAR(255) NOT NULL,
  CONSTRAINT `fk_saved_reports_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_saved_reports_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `settings` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `key` VARCHAR(255) NOT NULL,
  `value` TEXT NOT NULL,
  `encrypted` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_settings_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `stock_adjustments` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `quantity_after` INT NOT NULL,
  `adjustment_quantity` INT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `product_variant_id` BIGINT UNSIGNED NULL,
  CONSTRAINT `fk_stock_adjustments_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_stock_adjustments_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_stock_adjustments_product_variant_id` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`),
  CONSTRAINT `fk_stock_adjustments_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `stock_audit_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `stock_audit_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `product_variant_id` BIGINT UNSIGNED NOT NULL,
  `location_id` BIGINT UNSIGNED NOT NULL,
  `system_quantity` INT NOT NULL,
  `counted_quantity` INT NOT NULL,
  `discrepancy` INT NOT NULL,
  `status` VARCHAR(255) NOT NULL,
  `counted_at` TIMESTAMP NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_stock_audit_items_stock_audit_id` FOREIGN KEY (`stock_audit_id`) REFERENCES `stock_audits` (`id`),
  CONSTRAINT `fk_stock_audit_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_stock_audit_items_product_variant_id` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variants` (`id`),
  CONSTRAINT `fk_stock_audit_items_location_id` FOREIGN KEY (`location_id`) REFERENCES `product_locations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `stock_audits` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `audit_number` VARCHAR(255) NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `status` VARCHAR(255) NOT NULL,
  `started_at` TIMESTAMP NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `notes` TEXT NOT NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_stock_audits_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_stock_audits_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `stock_transfer_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `stock_transfer_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `quantity` INT NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_stock_transfer_items_stock_transfer_id` FOREIGN KEY (`stock_transfer_id`) REFERENCES `stock_transfers` (`id`),
  CONSTRAINT `fk_stock_transfer_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `stock_transfers` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `transfer_number` VARCHAR(255) NOT NULL,
  `from_location_id` BIGINT UNSIGNED NOT NULL,
  `to_location_id` BIGINT UNSIGNED NOT NULL,
  `transferred_by` BIGINT UNSIGNED NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `notes` TEXT NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `from_warehouse_id` BIGINT UNSIGNED NOT NULL,
  `to_warehouse_id` BIGINT UNSIGNED NOT NULL,
  `is_inter_warehouse` BOOLEAN NOT NULL,
  `shipping_method` VARCHAR(255) NOT NULL,
  `tracking_number` VARCHAR(255) NOT NULL,
  `shipped_at` TIMESTAMP NOT NULL,
  `estimated_arrival` TIMESTAMP NOT NULL,
  CONSTRAINT `fk_stock_transfers_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_stock_transfers_from_location_id` FOREIGN KEY (`from_location_id`) REFERENCES `product_locations` (`id`),
  CONSTRAINT `fk_stock_transfers_to_location_id` FOREIGN KEY (`to_location_id`) REFERENCES `product_locations` (`id`),
  CONSTRAINT `fk_stock_transfers_transferred_by` FOREIGN KEY (`transferred_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_stock_transfers_from_warehouse_id` FOREIGN KEY (`from_warehouse_id`) REFERENCES `warehouses` (`id`),
  CONSTRAINT `fk_stock_transfers_to_warehouse_id` FOREIGN KEY (`to_warehouse_id`) REFERENCES `warehouses` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `suppliers` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `code` VARCHAR(255) NOT NULL,
  `contact_name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `phone` VARCHAR(255) NOT NULL,
  `address` TEXT NOT NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(255) NOT NULL,
  `zip_code` VARCHAR(255) NOT NULL,
  `country` VARCHAR(255) NOT NULL,
  `website` VARCHAR(255) NOT NULL,
  `payment_terms` VARCHAR(255) NOT NULL,
  `currency` VARCHAR(3) NOT NULL,
  `notes` TEXT NOT NULL,
  `metadata` JSON NOT NULL,
  `is_active` BOOLEAN NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_suppliers_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `users` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NULL,
  `name` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `created_at` TIMESTAMP NULL,
  `updated_at` TIMESTAMP NULL,
  `notification_preferences` JSON NOT NULL,
  `dashboard_widgets` JSON NOT NULL,
  `two_factor_secret` TEXT NOT NULL,
  `two_factor_enabled` BOOLEAN NOT NULL,
  `two_factor_recovery_codes` TEXT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE `warehouse_user` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `warehouse_id` BIGINT UNSIGNED NOT NULL,
  `user_id` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_warehouse_user_warehouse_id` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`id`),
  CONSTRAINT `fk_warehouse_user_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `warehouses` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `code` VARCHAR(50) NOT NULL,
  `description` TEXT NOT NULL,
  `address_line_1` VARCHAR(255) NOT NULL,
  `address_line_2` VARCHAR(255) NOT NULL,
  `city` VARCHAR(255) NOT NULL,
  `province` VARCHAR(100) NOT NULL,
  `postal_code` VARCHAR(20) NOT NULL,
  `country` VARCHAR(2) NOT NULL,
  `phone` VARCHAR(30) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `manager_name` VARCHAR(255) NOT NULL,
  `timezone` VARCHAR(50) NOT NULL,
  `currency` VARCHAR(3) NOT NULL,
  `is_default` BOOLEAN NOT NULL,
  `is_active` BOOLEAN NOT NULL,
  `priority` INT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  `deleted_at` TIMESTAMP,
  CONSTRAINT `fk_warehouses_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `webhook_deliveries` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `webhook_id` BIGINT UNSIGNED NOT NULL,
  `event` VARCHAR(255) NOT NULL,
  `payload` JSON NOT NULL,
  `response_body` TEXT NOT NULL,
  `attempts` TINYINT UNSIGNED NOT NULL,
  `next_retry_at` TIMESTAMP NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `created_at` TIMESTAMP NOT NULL,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  CONSTRAINT `fk_webhook_deliveries_webhook_id` FOREIGN KEY (`webhook_id`) REFERENCES `webhooks` (`id`),
  CONSTRAINT `fk_webhook_deliveries_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `webhooks` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `name` VARCHAR(255) NOT NULL,
  `url` VARCHAR(255) NOT NULL,
  `secret` VARCHAR(64) NOT NULL,
  `events` JSON NOT NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_webhooks_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_webhooks_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `work_order_items` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `work_order_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `quantity_required` DECIMAL(10,2) NOT NULL,
  `quantity_consumed` DECIMAL(10,2) NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_work_order_items_work_order_id` FOREIGN KEY (`work_order_id`) REFERENCES `work_orders` (`id`),
  CONSTRAINT `fk_work_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB;

CREATE TABLE `work_orders` (

  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `organization_id` BIGINT UNSIGNED NOT NULL,
  `product_id` BIGINT UNSIGNED NOT NULL,
  `created_by` BIGINT UNSIGNED NOT NULL,
  `warehouse_id` BIGINT UNSIGNED NOT NULL,
  `work_order_number` VARCHAR(255) NOT NULL,
  `quantity` INT NOT NULL,
  `quantity_produced` INT NOT NULL,
  `status` VARCHAR(50) NOT NULL,
  `started_at` TIMESTAMP NOT NULL,
  `completed_at` TIMESTAMP NOT NULL,
  `notes` TEXT NOT NULL,
  `created_at` TIMESTAMP,
  `updated_at` TIMESTAMP,
  CONSTRAINT `fk_work_orders_organization_id` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`),
  CONSTRAINT `fk_work_orders_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `fk_work_orders_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_work_orders_warehouse_id` FOREIGN KEY (`warehouse_id`) REFERENCES `warehouses` (`id`)
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE `cache` (
`key` VARCHAR(255) NOT NULL PRIMARY KEY, `value` MEDIUMTEXT NOT NULL, `expiration` INT NOT NULL
) ENGINE=InnoDB;
CREATE TABLE `cache_locks` (
`key` VARCHAR(255) NOT NULL PRIMARY KEY, `owner` VARCHAR(255) NOT NULL, `expiration` INT NOT NULL
) ENGINE=InnoDB;
CREATE TABLE `jobs` (
`id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, `queue` VARCHAR(255) NOT NULL, `payload` LONGTEXT NOT NULL, `attempts` TINYINT UNSIGNED NOT NULL, `reserved_at` INT UNSIGNED NULL, `available_at` INT UNSIGNED NOT NULL, `created_at` INT UNSIGNED NOT NULL
) ENGINE=InnoDB;
CREATE TABLE `job_batches` (
`id` VARCHAR(255) NOT NULL PRIMARY KEY, `name` VARCHAR(255) NOT NULL, `total_jobs` INT NOT NULL, `pending_jobs` INT NOT NULL, `failed_jobs` INT NOT NULL, `failed_job_ids` LONGTEXT NOT NULL, `options` MEDIUMTEXT NULL, `cancelled_at` INT NULL, `created_at` INT NOT NULL, `finished_at` INT NULL
) ENGINE=InnoDB;
CREATE TABLE `failed_jobs` (
`id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, `uuid` VARCHAR(255) NOT NULL UNIQUE, `connection` TEXT NOT NULL, `queue` TEXT NOT NULL, `payload` LONGTEXT NOT NULL, `exception` LONGTEXT NOT NULL, `failed_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE `password_reset_tokens` (
`email` VARCHAR(255) NOT NULL PRIMARY KEY, `token` VARCHAR(255) NOT NULL, `created_at` TIMESTAMP NULL
) ENGINE=InnoDB;
CREATE TABLE `sessions` (
`id` VARCHAR(255) NOT NULL PRIMARY KEY, `user_id` BIGINT UNSIGNED NULL, `ip_address` VARCHAR(45) NULL, `user_agent` TEXT NULL, `payload` LONGTEXT NOT NULL, `last_activity` INT NOT NULL, KEY `idx_sessions_user_id` (`user_id`)
) ENGINE=InnoDB;
CREATE TABLE `system_settings` (
`id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, `key` VARCHAR(255) NOT NULL UNIQUE, `value` TEXT NULL, `type` VARCHAR(255) NOT NULL DEFAULT 'string', `description` TEXT NULL, `is_public` BOOLEAN NOT NULL DEFAULT FALSE, `created_at` TIMESTAMP NULL, `updated_at` TIMESTAMP NULL
) ENGINE=InnoDB;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE `product_categories` (
`id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, `organization_id` BIGINT UNSIGNED NOT NULL, `parent_id` BIGINT UNSIGNED NULL, `name` VARCHAR(255) NOT NULL, `slug` VARCHAR(255) NOT NULL, `description` TEXT NULL, `is_active` BOOLEAN NOT NULL DEFAULT TRUE, `created_at` TIMESTAMP NULL, `updated_at` TIMESTAMP NULL, `deleted_at` TIMESTAMP NULL, UNIQUE KEY `uq_product_categories_slug` (`slug`), CONSTRAINT `fk_product_categories_organization` FOREIGN KEY (`organization_id`) REFERENCES `organizations` (`id`) ON DELETE CASCADE, CONSTRAINT `fk_product_categories_parent` FOREIGN KEY (`parent_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB;
