--- Views ---

--- Public employee information ---
CREATE OR REPLACE VIEW public_employees_info AS
SELECT 
    e.employee_id,
    e.full_name,
    j.job_name,
    e.hire_date,
    CASE 
        WHEN e.firing_date IS NULL THEN 'Active'
        ELSE 'Inactive'
    END AS employment_status
FROM employees e
JOIN jobs j ON e.job_id = j.job_id;

--- Access Level ---
CREATE OR REPLACE VIEW warehouse_worker_view AS
SELECT 
    i.item_id,
    i.item_name,
    c.category_name,
    i.brand,
    i.amount AS stock_amount,
    s.supplier_name,
    sa.arrival_date,
    sa.amount AS last_arrival_amount
FROM items i
LEFT JOIN categories c ON i.category_id = c.category_id
LEFT JOIN suppliers s ON i.supplier_id = s.supplier_id
LEFT JOIN supplies_arrivals sa ON i.item_id = sa.item_id
WHERE i.amount > 0;