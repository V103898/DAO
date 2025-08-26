-- Создание таблицы CUSTOMERS
CREATE TABLE IF NOT EXISTS CUSTOMERS (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    surname VARCHAR(50) NOT NULL,
    age INTEGER NOT NULL,
    phone_number VARCHAR(15)
);

-- Создание таблицы ORDERS
CREATE TABLE IF NOT EXISTS ORDERS (
    id SERIAL PRIMARY KEY,
    date DATE NOT NULL DEFAULT CURRENT_DATE,
    customer_id INTEGER NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(id)
);

-- Вставка тестовых данных
INSERT INTO CUSTOMERS (name, surname, age, phone_number) VALUES
('Alexey', 'Ivanov', 25, '+79171234567'),
('Roman', 'Petrov', 30, '+79199876543'),
('Ivan', 'Sidorov', 35, '+79167778899'),
('Anna', 'Smirnova', 28, '+79165554433'),
('Oleg', 'Kuznetsov', 40, '+79163332211');

INSERT INTO ORDERS (date, customer_id, product_name, amount) VALUES
('2024-01-15', 1, 'Laptop', 1500.00),
('2024-01-16', 2, 'Smartphone', 800.00),
('2024-01-17', 1, 'Headphones', 150.00),
('2024-01-18', 3, 'Tablet', 500.00),
('2024-01-19', 4, 'Monitor', 300.00),
('2024-01-20', 5, 'Keyboard', 100.00),
('2024-01-21', 2, 'Mouse', 50.00);