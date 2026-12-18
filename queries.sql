
--LVL 1 
--[ ] Show all dishes.
SELECT * FROM dishes;


--[ ] Display the name and price of the dishes.
 SELECT d.name , d.price FROM dishes d;

 --[ ] Show restaurants and their type of cuisine.

SELECT r.name, r.cuisine_type FROM restaurants r;

--[ ] Display categories without duplicates.

SELECT DISTINCT d.category FROM dishes d;

-- LVL 2

--[ ] Show desserts.
 SELECT * FROM dishes WHERE dishes.category = 'Dessert';


--[ ] Show dishes from restaurant #2.

  SELECT * FROM dishes d WHERE d.restaurant_id = 2;


--[ ] Show dishes requiring more than 45 minutes.
SELECT * FROM dishes d WHERE d.preparation_time >= 45;

--[ ] Show dishes between 30 and 80 DH.
SELECT * FROM dishes d WHERE d.price >= 30 AND d.price <= 80;

--[ ] Search for dishes containing "chicken" in their name.

SELECT * FROM dishes d WHERE d.name ILIKE '%Chicken%';

--[ ] Display Tajines, Couscous and Pastillas in one query.

 SELECT * FROM dishes d WHERE d.category IN ('Tajine', 'Couscous', 'Pastilla');

--[ ] Show closed healthy restaurants

 SELECT * FROM restaurants r WHERE r.cuisine_type = 'healthy' AND r.open = 't';



-- Level 3 — Sort and limit

--[ ] Sort the dishes from newest to oldest.

SELECT * FROM dishes d ORDER BY d.date_added;

--[ ] Show the Top 5 most ordered dishes.
LINE 1: SELECT * FROM dishes d OREDER BY d.number_of_commands DESC LIMIT 5;


--[ ] Show the 3 cheapest dishes.

SELECT * FROM dishes d ORDER BY d.price ASC LIMIT 3;

--[ ] Sort by category, then by name.

 SELECT * FROM dishes d ORDER BY d.category ASC;

  SELECT * FROM dishes d ORDER BY d.name ASC;

--Level 4 — Calculate


--[ ] Count the total number of dishes.

SELECT COUNT(*) FROM dishes ;


--[ ] Calculate the average price to 2 decimal places.

 SELECT AVG(d.price) FROM dishes d;



--[ ] Display the minimum and maximum price.

 SELECT MIN(d.price) FROM dishes d;
 SELECT MAX(d.price) FROM dishes d;


 --[ ] Calculate the total number of orders.
 yallEats=# SELECT SUM(d.number_of_commands) FROM dishes d;

--[ ] Calculate the total preparation time in hous

SELECT COUNT(*), SUM(d.preparation_time)/60 FROM dishes d;


--[ ] Count the dishes by category.

SELECT category , COUNT(*) FROM dishes GROUP BY category;


--[ ] Calculate the orders by category, from most to least ordered.
SELECT category, SUM(number_of_commands) FROM dishes GROUP BY category ORDER BY sum DESC

--[ ] Display categories containing at least 3 dishes.

SELECT category,  COUNT(category) AS number_of_categs FROM dishes GROUP BY
category HAVING COUNT(category) >= 3;