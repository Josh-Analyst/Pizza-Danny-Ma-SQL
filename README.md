# Pizza-Danny-Ma-SQL
SQL Documentation Analysis

### Project Overview
Did you know that over 115 million kilograms of pizza are consumed worldwide every day? At least, that's according to the statistic Danny came across!

Inspired by an idea combining 80s retro styling with the future of pizza delivery, Danny launched Pizza Runner, a pizza delivery business built around a simple concept: connect customers ordering fresh pizzas with freelance delivery runners.

To bring his idea to life, Danny recruited a team of runners to deliver pizzas from Pizza Runner Headquarters (his house!) and invested in developing a mobile application to manage customer orders and delivery operations.

As the business began receiving orders, Danny needed more than just a functioning delivery app. He needed reliable insights into customer ordering patterns, pizza preferences, runner performance, delivery efficiency, and overall business operations.

This is where data analytics comes in.

### Business Objective 
This project uses SQL to analyse Pizza Runner's operational data and answer important business questions that can help Danny understand business performance, identify operational challenges, and make data-driven decisions.

The analysis covers:

Customer Orders: Understand order volumes, customer activity, and pizza preferences.

Runner Performance: Evaluate successful deliveries and runner performance.

Delivery Operations: Investigate delivery times, distances, and cancellation rates.

Pizza Insights: Analyse pizza types, ingredients, exclusions, and extras.

Operational Efficiency: Identify patterns and opportunities to improve the customer and delivery experience.

### Dataset Overview

The dataset contains six relational tables:

| Column | Description |
|---|---|
| runners | Runner registration details. |
| customer_orders | Customer orders, pizza selections, exclusions, and extras. |
| runner_orders | Delivery assignments, pickup times, distances, durations, and cancellations. |
| pizza_names | Pizza types available on the menu. |
| pizza_recipes | Ingredients associated with each pizza type.|
| pizza_toppings | Topping IDs and their corresponding names. |


### Tools & Technologies

- Microsoft SQL Server: Database management and querying.

- T-SQL: Data exploration, cleaning, transformation, and analysis.

- GitHub: Project documentation and version control.


### Key Analysis Areas

The project follows a structured approach to answering business questions:

- Data exploration and understanding.

- Data cleaning and standardisation.

- Customer and order analysis.

- Runner and delivery performance analysis.

- Pizza ingredients and customisation analysis.

- Business insights and recommendations.

### Expected Outcome

The goal is to transform raw operational data into meaningful business insights that help Danny understand how Pizza Runner operates, evaluate delivery performance, identify potential inefficiencies, and uncover opportunities for business growth.


1. How many pizzas were ordered?
   
![Pizza Orrder](Total%20Pizza%20Order%201.png)

2. How many unique customer orders were made?
   
![Pizza Order](Total%20Sucessful%20orders.png)

3. How many successful orders were delivered by each runner?

![Pizza Order](Successful%20orders%20Delivered.png)

Project Deliverables

The repository contains:

1. SQL scripts used to create and analyse the datasets.

2. Results generated from the business analysis.

### Key findings and business recommendations.

Project documentation explaining the analytical process.

### Conclusion

This project demonstrates how SQL can transform basic transactional records into meaningful business insights.

By analysing customer spending, visit frequency, and menu preferences, Danny's Diner can better understand its customers and make informed decisions to improve customer satisfaction and business performance.


