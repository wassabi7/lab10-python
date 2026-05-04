CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    bank_account VARCHAR(30)
);

CREATE TABLE materials (
    material_id SERIAL PRIMARY KEY,
    material_name VARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL
);

CREATE TABLE supplies (
    supply_id SERIAL PRIMARY KEY,
    supply_date DATE NOT NULL,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    material_id INTEGER REFERENCES materials(material_id),
    delivery_days INTEGER CHECK (delivery_days BETWEEN 1 AND 7),
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);

INSERT INTO suppliers (company_name, contact_person, phone, bank_account) VALUES
('ТОВ "ЛісТрейд"', 'Іваненко С.П.', '+380501234567', 'UA123456789012345678901'),
('ПП "МеталПром"', 'Петренко А.В.', '+380671234567', 'UA987654321098765432109'),
('ФОП Ковальчук', 'Ковальчук О.М.', '+380931234567', 'UA112233445566778899001'),
('ТОВ "БудМат"', 'Сидоренко В.І.', '+380991234567', 'UA556677889900112233445');

INSERT INTO materials (material_name, price) VALUES
('Деревина сосна', 4500.00),
('Деревина дуб', 8500.00),
('Лак меблевий', 320.50),
('Сталеві кріплення', 125.00),
('Фанера 18мм', 980.00);

INSERT INTO supplies (supply_date, supplier_id, material_id, delivery_days, quantity) VALUES
('2025-04-01', 1, 1, 3, 150),
('2025-04-05', 2, 3, 2, 80),
('2025-04-10', 1, 2, 4, 45),
('2025-04-12', 3, 4, 1, 500),
('2025-04-15', 4, 5, 5, 120);