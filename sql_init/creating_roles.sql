--- Roles ---
CREATE ROLE administrator;
CREATE ROLE manager;
CREATE ROLE salesperson;
CREATE ROLE warehouse_worker;
CREATE ROLE accountant;
CREATE ROLE support;

-- Привязка пользователей к ролям
CREATE USER admin_user WITH PASSWORD 'admin123';
CREATE USER mgr_user WITH PASSWORD 'manager123';
CREATE USER wh_user WITH PASSWORD 'warehouse123';
CREATE USER sale_user WITH PASSWORD 'sales123';
CREATE USER acc_user WITH PASSWORD 'account123';
CREATE USER sup_user WITH PASSWORD 'support123';

GRANT administrator TO admin_user;
GRANT manager TO mgr_user;
GRANT warehouse_worker TO wh_user;
GRANT salesperson TO sale_user;
GRANT accountant TO acc_user;
GRANT support TO sup_user;
