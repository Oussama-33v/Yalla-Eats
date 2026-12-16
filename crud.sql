-- insert data into table;
--add a dish to a restaurant

INSERT INTO dishes (name, category, price, preparation_time, calories, number_of_commands, date_added, restaurant_id) 
VALUES ('Lamb Tajine with Prunes & Almonds', 'Tajine', 95.00, 45, 780, 42, '2026-01-20', 1),

-- update raw data by increasing the nubmer of orders by 1;

UPDATE dishes SET number_of_commands = number_of_commands + 1;

--  remove a dish from the menu;

DELETE FROM dishes
WHERE dishes.id = 1;