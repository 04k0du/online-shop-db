-- Indexes ---

-- Customers_hash
CREATE INDEX idx_hash_customers_email ON customers USING HASH (email);
CREATE INDEX idx_hash_customers_phone ON customers USING HASH (phone);

-- Employees_hash
CREATE INDEX idx_hash_employees_email ON employees USING HASH (email);
CREATE INDEX idx_hash_employees_phone ON employees USING HASH (phone);
-- Employees
CREATE INDEX idx_employees_job_id ON employees(job_id);

-- Items
CREATE INDEX idx_items_category_id ON items(category_id);
CREATE INDEX idx_items_supplier_id ON items(supplier_id);
CREATE INDEX idx_items_name ON items(item_name);

-- Orders
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_date ON orders(order_date);

-- Order Details
CREATE INDEX idx_order_details_order_id ON order_details(order_id);
CREATE INDEX idx_order_details_item_id ON order_details(item_id);

-- Supplies Arrivals
CREATE INDEX idx_supplies_arrivals_supplier_id ON supplies_arrivals(supplier_id);
CREATE INDEX idx_supplies_arrivals_item_id ON supplies_arrivals(item_id);
CREATE INDEX idx_supplies_arrivals_date ON supplies_arrivals(arrival_date);
