-- ==============================
-- Sample Data for E-Commerce DB
-- ==============================

-- Insert Customers
INSERT INTO customers VALUES
(1,'Rahul Sharma','Hyderabad','Telangana','2024-01-10'),
(2,'Anita Rao','Bangalore','Karnataka','2024-02-15'),
(3,'Vikram Singh','Chennai','Tamil Nadu','2024-03-12'),
(4,'Priya Verma','Mumbai','Maharashtra','2024-04-05');

-- Insert Products
INSERT INTO products VALUES
(1,'Laptop','Electronics',60000),
(2,'Smartphone','Electronics',25000),
(3,'Headphones','Accessories',2000),
(4,'Office Chair','Furniture',8000);

-- Insert Orders
INSERT INTO orders VALUES
(1,1,'2024-05-01'),
(2,2,'2024-05-03'),
(3,1,'2024-06-10'),
(4,3,'2024-06-15'),
(5,4,'2024-07-01');

-- Insert Order Items
INSERT INTO order_items VALUES
(1,1,1,1),
(2,1,3,2),
(3,2,2,1),
(4,3,4,1),
(5,4,2,2),
(6,5,1,1);
