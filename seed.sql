INSERT INTO restaurants (id, name, manager_username, cuisine_type, open, registration_date)
 VALUES
(2, 'Napoli Forno', 'marco_b', 'Italian', TRUE, '2026-02-10'),
(3, 'Casa Smash & Grill', 'youssef_m', 'street food', TRUE, '2026-03-05'),
(4, 'Medina Royal Kitchen', 'salma_k', 'Moroccan', TRUE, '2026-04-20'),
(5, 'Sweet Sahara', 'nadia_p', 'dessert', FALSE, '2026-05-12'),
(6, 'Green Oasis', 'omar_h', 'healthy', TRUE, '2026-06-01');

SELECT setval(pg_get_serial_sequence('restaurants', 'id'), (SELECT MAX(id) FROM restaurants));



INSERT INTO dishes (name, category, price, preparation_time, calories, number_of_commands, date_added, restaurant_id) VALUES
-- Restaurant 1: Dar Zitouna (Moroccan)
('Lamb Tajine with Prunes & Almonds', 'Tajine', 95.00, 45, 780, 42, '2026-01-20', 1),
('Royal Seven-Vegetable Couscous', 'Couscous', 85.00, 40, 710, 65, '2026-02-04', 1),
('Seafood Pastilla', 'Pastilla', 120.00, 50, 820, 31, '2026-03-14', 1),
('Moroccan Zaalouk & Taktouka Salad', 'Salad', 35.00, 15, 220, 28, '2026-04-02', 1),
('Mint Tea & Gazelle Horns', 'Drink', 25.00, 10, 190, 90, '2026-05-19', 1),

-- Restaurant 2: Napoli Forno (Italian)
('Margherita Verace Pizza', 'Pizza', 65.00, 20, 640, 88, '2026-02-18', 2),
('Quattro Formaggi Pizza', 'Pizza', 85.00, 22, 890, 54, '2026-03-27', 2),
('Truffe & Burrata Pizza', 'Pizza', 115.00, 25, 920, 37, '2026-06-11', 2),
('Caprese Bufala Salad', 'Salad', 55.00, 12, 340, 19, '2026-07-08', 2),
('Classic Tiramisu', 'Dessert', 45.00, 10, 480, 61, '2026-08-22', 2),

-- Restaurant 3: Casa Smash & Grill (street food)
('Double Atlas Smash Burger', 'Burger', 70.00, 18, 860, 112, '2026-03-10', 3),
('Spicy Harissa Chicken Burger', 'Burger', 60.00, 16, 720, 79, '2026-04-25', 3),
('Truffle Mushroom Beef Burger', 'Burger', 80.00, 20, 910, 48, '2026-06-30', 3),
('Crispy Caesar Chicken Salad', 'Salad', 50.00, 14, 430, 23, '2026-08-05', 3),
('Homemade Ginger Lemonade', 'Drink', 22.00, 5, 110, 95, '2026-09-14', 3),

-- Restaurant 4: Medina Royal Kitchen (Moroccan)
('Chicken Tajine with Olives & Preserved Lemon', 'Tajine', 75.00, 35, 650, 74, '2026-05-03', 4),
('Tfaya Couscous with Caramelized Onions', 'Couscous', 90.00, 45, 760, 51, '2026-06-19', 4),
('Traditional Chicken & Almond Pastilla', 'Pastilla', 110.00, 50, 840, 39, '2026-07-28', 4),
('Avocado & Almond Smoothie', 'Drink', 30.00, 8, 320, 67, '2026-09-02', 4),

-- Restaurant 5: Sweet Sahara (dessert - closed restaurant)
('Pistachio & Rosewater Mille-Feuille', 'Dessert', 42.00, 15, 510, 15, '2026-05-20', 5),
('Saffron & Honey Panna Cotta', 'Dessert', 38.00, 10, 390, 12, '2026-10-11', 5),
('Spiced Moroccan Hot Chocolate', 'Drink', 28.00, 8, 290, 21, '2026-11-04', 5);