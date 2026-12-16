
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

 