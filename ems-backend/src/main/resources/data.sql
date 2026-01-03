-- ===============================
-- 🧑‍💼 Sample Employees
-- ===============================

INSERT INTO employees (id, name, email, department, phone, address, role)
VALUES
    (1, 'Alice HR', 'alice.hr@example.com', 'Human Resources', '9876543210', '123 HR Street', 'HR'),
    (2, 'Varun Gobinath', 'varun.employee@example.com', 'Sales', '9123456780', '456 Sales Avenue', 'EMPLOYEE'),
    (3, 'Sowmiya J', 'sowmiya.employee@example.com', 'Marketing', '9988776655', '789 Marketing Blvd', 'EMPLOYEE');

-- ===============================
-- 📋 Sample Tasks
-- ===============================

INSERT INTO tasks (id, title, description, date_assigned, status, employee_id)
VALUES
    (1, 'Prepare Sales Report', 'Collect and summarize sales data for November', CURDATE(), 'NOT_STARTED', 2),
    (2, 'Review Data Sheet', 'Verify and format Excel data for accuracy', CURDATE(), 'PENDING', 2),
    (3, 'Update Website', 'Refresh homepage content and images', CURDATE(), 'NOT_STARTED', 3);
