--- Grant Rights ---
-- Администратор – полный доступ
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO administrator;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO administrator;

-- Менеджер – заказы, клиенты, общая информация о сотрудниках
GRANT SELECT, INSERT, UPDATE ON orders, order_details, customers TO manager;
GRANT SELECT ON public_employees_info TO manager;

-- Продавец – оформление заказов, просмотр товаров и клиентов
GRANT SELECT, INSERT ON orders, order_details, customers, items TO salesperson;

-- Складской работник – складской VIEW, обновление остатков
GRANT SELECT ON warehouse_worker_view TO warehouse_worker;
GRANT SELECT, UPDATE(amount) ON items TO warehouse_worker;
GRANT SELECT ON supplies_arrivals TO warehouse_worker;

-- Бухгалтер – доступ к заказам и товарам для отчётности
GRANT SELECT ON orders, order_details, items TO accountant;

-- Служба поддержки – работа с клиентами и статусами заказов
GRANT SELECT, UPDATE(status) ON orders TO support;
GRANT SELECT ON customers TO support;
