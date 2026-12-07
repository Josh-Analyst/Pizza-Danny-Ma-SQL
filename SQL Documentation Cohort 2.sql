
-- ============================================
-- PIZZA RUNNER DATASET
-- Microsoft SQL Server (T-SQL)
-- ============================================

-- 1. CREATE DATABASE SCHEMA
IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'pizza_runner'
)
BEGIN
    EXEC('CREATE SCHEMA pizza_runner');
END;
GO

-- ============================================
-- 2. RUNNERS TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.runners;
GO

CREATE TABLE pizza_runner.runners (
    runner_id INT,
    registration_date DATE
);
GO

INSERT INTO pizza_runner.runners
    (runner_id, registration_date)
VALUES
    (1, '2021-01-01'),
    (2, '2021-01-03'),
    (3, '2021-01-08'),
    (4, '2021-01-15');
GO

-- ============================================
-- 3. CUSTOMER ORDERS TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.customer_orders;
GO

CREATE TABLE pizza_runner.customer_orders (
    order_id INT,
    customer_id INT,
    pizza_id INT,
    exclusions VARCHAR(50),
    extras VARCHAR(50),
    order_time DATETIME2
);
GO

INSERT INTO pizza_runner.customer_orders
    (order_id, customer_id, pizza_id, exclusions, extras, order_time)
VALUES
    (1, 101, 1, '', '', '2020-01-01 18:05:02'),
    (2, 101, 1, '', '', '2020-01-01 19:00:52'),
    (3, 102, 1, '', '', '2020-01-02 23:51:23'),
    (3, 102, 2, '', NULL, '2020-01-02 23:51:23'),
    (4, 103, 1, '4', '', '2020-01-04 13:23:46'),
    (4, 103, 1, '4', '', '2020-01-04 13:23:46'),
    (4, 103, 2, '4', '', '2020-01-04 13:23:46'),
    (5, 104, 1, 'null', '1', '2020-01-08 21:00:29'),
    (6, 101, 2, 'null', 'null', '2020-01-08 21:03:13'),
    (7, 105, 2, 'null', '1', '2020-01-08 21:20:29'),
    (8, 102, 1, 'null', 'null', '2020-01-09 23:54:33'),
    (9, 103, 1, '4', '1, 5', '2020-01-10 11:22:59'),
    (10, 104, 1, 'null', 'null', '2020-01-11 18:34:49'),
    (10, 104, 1, '2, 6', '1, 4', '2020-01-11 18:34:49');
GO

-- ============================================
-- 4. RUNNER ORDERS TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.runner_orders;
GO

CREATE TABLE pizza_runner.runner_orders (
    order_id INT,
    runner_id INT,
    pickup_time VARCHAR(19),
    distance VARCHAR(7),
    duration VARCHAR(10),
    cancellation VARCHAR(23)
);
GO

INSERT INTO pizza_runner.runner_orders
    (order_id, runner_id, pickup_time, distance, duration, cancellation)
VALUES
    (1, 1, '2020-01-01 18:15:34', '20km', '32 minutes', ''),
    (2, 1, '2020-01-01 19:10:54', '20km', '27 minutes', ''),
    (3, 1, '2020-01-03 00:12:37', '13.4km', '20 mins', NULL),
    (4, 2, '2020-01-04 13:53:03', '23.4', '40', NULL),
    (5, 3, '2020-01-08 21:10:57', '10', '15', NULL),
    (6, 3, 'null', 'null', 'null', 'Restaurant Cancellation'),
    (7, 2, '2020-01-08 21:30:45', '25km', '25mins', 'null'),
    (8, 2, '2020-01-10 00:15:02', '23.4 km', '15 minute', 'null'),
    (9, 2, 'null', 'null', 'null', 'Customer Cancellation'),
    (10, 1, '2020-01-11 18:50:20', '10km', '10minutes', 'null');
GO

-- ============================================
-- 5. PIZZA NAMES TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.pizza_names;
GO

CREATE TABLE pizza_runner.pizza_names (
    pizza_id INT,
    pizza_name VARCHAR(50)
);
GO

INSERT INTO pizza_runner.pizza_names
    (pizza_id, pizza_name)
VALUES
    (1, 'Meatlovers'),
    (2, 'Vegetarian');
GO

-- ============================================
-- 6. PIZZA RECIPES TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.pizza_recipes;
GO

CREATE TABLE pizza_runner.pizza_recipes (
    pizza_id INT,
    toppings VARCHAR(MAX)
);
GO

INSERT INTO pizza_runner.pizza_recipes
    (pizza_id, toppings)
VALUES
    (1, '1, 2, 3, 4, 5, 6, 8, 10'),
    (2, '4, 6, 7, 9, 11, 12');
GO

-- ============================================
-- 7. PIZZA TOPPINGS TABLE
-- ============================================

DROP TABLE IF EXISTS pizza_runner.pizza_toppings;
GO

CREATE TABLE pizza_runner.pizza_toppings (
    topping_id INT,
    topping_name VARCHAR(50)
);
GO

INSERT INTO pizza_runner.pizza_toppings
    (topping_id, topping_name)
VALUES
    (1, 'Bacon'),
    (2, 'BBQ Sauce'),
    (3, 'Beef'),
    (4, 'Cheese'),
    (5, 'Chicken'),
    (6, 'Mushrooms'),
    (7, 'Onions'),
    (8, 'Pepperoni'),
    (9, 'Peppers'),
    (10, 'Salami'),
    (11, 'Tomatoes'),
    (12, 'Tomato Sauce');
GO

-- ============================================
-- 8. VERIFY TABLES
-- ============================================

SELECT * FROM pizza_runner.runners;
SELECT * FROM pizza_runner.customer_orders;
SELECT * FROM pizza_runner.runner_orders;
SELECT * FROM pizza_runner.pizza_names;
SELECT * FROM pizza_runner.pizza_recipes;
SELECT * FROM pizza_runner.pizza_toppings;
GO

-- How many pizzas were ordered?

SELECT
    COUNT(*) AS total_pizzas_ordered
FROM pizza_runner.customer_orders;

-- How many unique customer orders were made?
SELECT 
    COUNT(DISTINCT order_id) AS unique_customer
FROM pizza_runner.customer_orders;


--How many successful orders were delivered by each runner?
SELECT
    runner_id,
    COUNT(order_id) AS successful_orders
FROM pizza_runner.runner_orders
WHERE cancellation IS NULL
   OR cancellation = ''
   OR cancellation = 'null'
GROUP BY runner_id
ORDER BY runner_id;