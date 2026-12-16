--creat the database

CREAT DATABSE yallaeats;


--creat the first table "restaurants"

CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    manager_username VARCHAR(100) NOT NULL,
    cuisine_type VARCHAR(50) NOT NULL CHECK (
        cuisine_type IN ('Moroccan', 'Italian', 'street food', 'healthy', 'dessert')
    ),
    open BOOLEAN NOT NULL DEFAULT TRUE,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE
);


INSERT INTO restaurants (name, manager_username, cuisine_type)
VALUES ('Atlas Flavors', 'amine_mgr', 'Moroccan');


--create the second table "dishes"

CREATE TABLE dishes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL CHECK (
        category IN ('Tajine', 'Couscous', 'Pastilla', 'Pizza', 'Burger', 'Salad', 'Dessert', 'Drink')
    ),
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    preparation_time INTEGER NOT NULL CHECK (preparation_time > 0),
    calories INTEGER CHECK (calories >= 0),
    number_of_commands INTEGER NOT NULL DEFAULT 0 CHECK (number_of_commands >= 0),
    date_added DATE NOT NULL DEFAULT CURRENT_DATE,
    restaurant_id INTEGER NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE
);


INSERT INTO dishes (name, category, price, preparation_time, calories, restaurant_id)
VALUES ('Chicken Tajine with Preserved Lemon', 'Tajine', 75.00, 35, 650, 1);
