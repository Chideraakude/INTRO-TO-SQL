CREATE Database BELLAVISTA_RESTAURANT;
USE BELLAVISTA_RESTAURANT;

CREATE TABLE Customers(
	customer_Id INT PRIMARY KEY AUTO_INCREMENT,
    full_Name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE


);

CREATE TABLE Branches(
	branch_Id INT PRIMARY KEY AUTO_INCREMENT,
    branch_Name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(200)


);

CREATE TABLE Restaurant_Tables(
	table_Id INT PRIMARY KEY AUTO_INCREMENT,
    branch_Id INT NOT NULL,
    table_Number INT NOT NULL,
    capacity INT NOT NULL,
    
    FOREIGN KEY (branch_Id)
    REFERENCES Branches(branch_Id)
    
    ON DELETE CASCADE,
    
    UNIQUE(branch_Id, table_Number)


);

CREATE TABLE Staff(
	staff_Id INT PRIMARY KEY AUTO_INCREMENT,
    branch_Id INT NOT NULL,
    full_Name VARCHAR(100),
	phone VARCHAR(20),
	email VARCHAR(100),
    role VARCHAR(30) NOT NULL,
    station VARCHAR(30),
    
    FOREIGN KEY (branch_Id)
    REFERENCES Branches(branch_Id)
    ON DELETE RESTRICT,
    
    CHECK (station IS NULL OR station IN('Grill', 'Pastry', 'Pasta'))

);

CREATE TABLE Menu_Items(
	menu_Item_Id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
	category VARCHAR(50) NOT NULL,
	description TEXT,
    price DECIMAL(10,2) NOT NULL,
    
    CHECK (category IN('Starter', 'Main', 'Dessert', 'Beverage'))

);

CREATE TABLE Reservations(
	reservation_Id INT PRIMARY KEY AUTO_INCREMENT,
    customer_Id INT NULL,
    contact_Name VARCHAR(100),
    contact_Phone VARCHAR(20),
    branch_Id INT NOT NULL,
    table_Id INT NOT NULL,
    reservation_Date DATE NOT NULL,
    reservation_Time TIME NOT NULL,
    party_Size INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    
    FOREIGN KEY (customer_Id)
    REFERENCES Customers(customer_Id)
    ON DELETE SET NULL,
    
    FOREIGN KEY (branch_Id)
    REFERENCES Branches(branch_Id)
    ON DELETE RESTRICT,
    
    FOREIGN KEY (table_Id)
    REFERENCES Restaurant_Tables(table_Id)
    ON DELETE RESTRICT,
    
    CHECK (status IN('Confirmed', 'Seated', 'Completed', 'No-Show'))

);

CREATE TABLE Orders(
	order_Id INT PRIMARY KEY AUTO_INCREMENT,
    table_Id INT NOT NULL,
	reservation_Id INT NULL,
    staff_Id INT NOT NULL,
    order_DateTime DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    
    FOREIGN KEY(table_Id)
    REFERENCES Restaurant_Tables(table_Id)
    ON DELETE RESTRICT,
    
    FOREIGN KEY (reservation_Id)
    REFERENCES Reservations(reservation_Id)
    ON DELETE SET NULL,
    
    FOREIGN KEY (staff_Id)
    REFERENCES Staff(staff_Id)
    ON DELETE RESTRICT,
    
    CHECK (status IN('Open', 'Served', 'Paid'))
    

);

CREATE TABLE Order_Items(
	order_Items_Id INT PRIMARY KEY AUTO_INCREMENT,
	order_Id INT NOT NULL,
    menu_Item_Id INT NOT NULL,
    quantity INT NOT NULL,
    price_At_Order DECIMAL(10,2) NOT NULL,
    
    FOREIGN KEY (order_Id)
    REFERENCES Orders(order_Id)
    ON DELETE CASCADE,
    
    FOREIGN KEY (menu_Item_Id)
    REFERENCES Menu_Items(menu_Item_Id)
    ON DELETE RESTRICT,
    
    CHECK (quantity > 0)

);

CREATE TABLE Payments(
	payment_Id INT PRIMARY KEY AUTO_INCREMENT,
	order_Id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_Method VARCHAR(20) NOT NULL,
    payment_Date DATE NOT NULL,
    
    FOREIGN KEY (order_Id)
    REFERENCES Orders(order_Id)
    ON DELETE RESTRICT,

	CHECK (payment_Method IN ('Cash', 'Card', 'Transfer'))

);

CREATE TABLE Station_Categories(
	station VARCHAR(30),
    category VARCHAR(50),
    PRIMARY KEY (station, category)
);

INSERT INTO Station_Categories(station, category) VALUES
('Grill', 'Main'),
('Grill', 'Starter'),
('Pasta', 'Main'),
('Pastry', 'Dessert'),
('Pastry', 'Beverage');

INSERT INTO Customers(full_Name,phone,email)

VALUES

('John Doe','08011111111','john@gmail.com'),

('Mary James','08022222222','mary@gmail.com'),

('Peter Obi','08033333333','peter@gmail.com'),

('Grace Williams','08044444444','grace@gmail.com'),

('Daniel Smith','08055555555','daniel@gmail.com');


INSERT INTO Branches (branch_Name, phone, address) VALUES
('BellaVista Ikeja',   '08099990001', '12 Allen Avenue, Ikeja, Lagos'),
('BellaVista VI',      '08099990002', '45 Adeola Odeku St, Victoria Island, Lagos');

INSERT INTO Restaurant_Tables (branch_Id, table_Number, capacity) VALUES
(1, 1, 2), (1, 2, 4), (1, 3, 4), (1, 4, 6),
(2, 1, 2), (2, 2, 4), (2, 3, 8);

INSERT INTO Staff (branch_Id, full_Name, phone, email, role, station) VALUES
(1, 'Chef Ade Bello',    '08066660001', 'ade.bello@bv.com',    'Chef',   'Grill'),
(1, 'Chef Ngozi Obi',    '08066660002', 'ngozi.obi@bv.com',    'Chef',   'Pastry'),
(1, 'Tunde Server',      '08066660003', 'tunde@bv.com',        'Server', NULL),
(1, 'Kemi Casual',       '08066660004', 'kemi@bv.com',         'Casual', NULL),
(2, 'Chef Marco Rossi',  '08066660005', 'marco.rossi@bv.com',  'Chef',   'Pasta'),
(2, 'Chef Uche Nwosu',   '08066660006', 'uche.nwosu@bv.com',   'Chef',   'Pastry'),
(2, 'Blessing Server',   '08066660007', 'blessing@bv.com',     'Server', NULL),
(2, 'Idle Chef Sam',     '08066660008', 'sam@bv.com',          'Chef',   'Grill');

INSERT INTO Menu_Items (name, category, description, price) VALUES
('Bruschetta',        'Starter',  'Grilled bread topped with tomato and basil', 2500.00),
('Calamari Fritti',   'Starter',  'Crispy fried squid with lemon aioli',         3500.00),
('Grilled Salmon',    'Main',     'Salmon fillet with seasonal vegetables',      8500.00),
('Fettuccine Alfredo','Main',     'Creamy pasta with parmesan',                  6000.00),
('Margherita Pizza',  'Main',     'Classic tomato, mozzarella, basil',           5500.00),
('Tiramisu',          'Dessert',  'Coffee-soaked sponge with mascarpone',        3000.00),
('Chocolate Lava Cake','Dessert', 'Warm cake with molten chocolate centre',      3200.00),
('Fresh Lemonade',    'Beverage', 'House-made lemonade',                        1500.00);

INSERT INTO Reservations
(customer_Id, contact_Name, contact_Phone, branch_Id, table_Id, reservation_Date, reservation_Time, party_Size, status)
VALUES
(1,    NULL,           NULL,           1, 2, '2026-07-20', '19:00:00', 4, 'completed'),
(2,    NULL,           NULL,           1, 3, '2026-07-21', '20:00:00', 3, 'confirmed'),
(NULL, 'Walk-in Femi', '08077770001',  1, 1, '2026-07-21', '18:30:00', 2, 'seated'),
(3,    NULL,           NULL,           2, 6, '2026-07-22', '19:30:00', 5, 'confirmed'),
(NULL, 'Walk-in Tola', '08077770002',  2, 5, '2026-07-19', '12:00:00', 2, 'completed'),
(4,    NULL,           NULL,           1, 2, '2026-07-15', '19:00:00', 4, 'confirmed'); 

INSERT INTO Orders (table_Id, reservation_Id, staff_Id, order_DateTime, status) VALUES
(2, 1, 3, '2026-07-20 19:10:00', 'paid'),
(3, 2, 3, '2026-07-21 20:05:00', 'served'),
(1, 3, 3, '2026-07-21 18:35:00', 'paid'),
(6, 4, 7, '2026-07-22 19:35:00', 'open'),
(5, 5, 7, '2026-07-19 12:05:00', 'paid'),
(4, NULL, 3, '2026-07-18 13:00:00', 'paid');

INSERT INTO Order_Items (order_Id, menu_Item_Id, quantity, price_At_Order) VALUES
(1, 3, 2, 8500.00),
(1, 6, 2, 3000.00),
(1, 8, 2, 1500.00),
(2, 4, 1, 6000.00),
(2, 1, 1, 2500.00),
(3, 5, 1, 5500.00),
(3, 8, 2, 1500.00),
(5, 3, 1, 8500.00),
(5, 7, 1, 3200.00),
(6, 5, 3, 5500.00),
(6, 8, 3, 1500.00);

INSERT INTO Payments (order_Id, amount, payment_Method, payment_Date) VALUES
(1, 24500.00, 'Card',     '2026-07-20'),
(3, 8500.00,  'Cash',     '2026-07-21'),
(5, 13100.00, 'Transfer', '2026-07-19'),
(6, 21000.00, 'Card',     '2026-07-18');