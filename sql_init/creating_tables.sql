--- Tables ---

--- Clients ---
CREATE TABLE customers (
    customer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL
);

--- Jobs list (working positions) ---
CREATE TABLE jobs (
    job_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    job_name VARCHAR(50) UNIQUE NOT NULL
);

--- Employees ---
CREATE TABLE employees (
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    job_id INT REFERENCES jobs(job_id) ON DELETE SET NULL,
    hire_date DATE NOT NULL,
    firing_date DATE,
    phone VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

--- Item categories ---
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
);

--- Suppliers ---
CREATE TABLE suppliers (
    supplier_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_phone VARCHAR(20) UNIQUE NOT NULL,
    reg_address VARCHAR(100) NOT NULL
);

--- Items ---
CREATE TABLE items (
    item_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES categories(category_id) ON DELETE SET NULL,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE SET NULL,
    brand VARCHAR(50),
    amount INT NOT NULL,
    description TEXT,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

--- Order status ENUM ---
CREATE TYPE order_status AS ENUM ('Delivered', 'Pending', 'Cancelled', 'Processing');

--- Orders ---
CREATE TABLE orders (
    order_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE SET NULL,
    employee_id INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    order_date DATE NOT NULL,
    status order_status DEFAULT 'Processing'
);

--- Order details ---
CREATE TABLE order_details (
    order_detail_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id INT REFERENCES items(item_id) ON DELETE CASCADE,
    quantity INT NOT NULL CHECK (quantity > 0)
);

--- Supplies arrivals ---
CREATE TABLE supplies_arrivals (
    arrival_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE SET NULL,
    item_id INT REFERENCES items(item_id) ON DELETE SET NULL,
    amount INT NOT NULL CHECK (amount > 0),
    arrival_date DATE NOT NULL
);
