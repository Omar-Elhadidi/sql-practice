-- Problem: 3-Topping Pizzas (DataLemur - Hard)
-- URL: https://datalemur.com/questions/pizzas-topping-cost
-- Pattern: Triple self-join with strict inequality (<) to generate unique alphabetically sorted combinations without duplicates.

SELECT  
  CONCAT(tb1.topping_name, ',', tb2.topping_name, ',', tb3.topping_name) AS pizza,
  tb1.ingredient_cost + tb2.ingredient_cost + tb3.ingredient_cost AS total_cost
FROM pizza_toppings tb1
CROSS JOIN pizza_toppings tb2
CROSS JOIN pizza_toppings tb3
WHERE tb1.topping_name < tb2.topping_name AND tb2.topping_name < tb3.topping_name 
ORDER BY total_cost DESC, pizza;
