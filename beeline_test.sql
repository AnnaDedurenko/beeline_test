SELECT *
FROM t_orders 
LIMIT 5;

-- Построить динамику маржи по неделям 
-- Предоставить запрос в SQL, нарисовать диаграму, 
-- указать лучшую неделю и сумму маржи				

-- маржа = цена продажи - себес
SELECT date_trunc('week', date_create)::date AS week,
		round(sum((price_b2c_gross - cost_price) * quantity), 2) AS margin
FROM t_orders 
GROUP BY week 
ORDER BY week

-- указать лучшую неделю и сумму маржи	
SELECT date_trunc('week', date_create)::date AS week,
		round(sum((price_b2c_gross - cost_price) * quantity), 2) AS margin
FROM t_orders 
GROUP BY week 
ORDER BY margin DESC
LIMIT 1;
-- 2022-07-25	3145895.07

-- Рассчитать маржу в рублях и % по всей компании за август в разрезе Сайта и Приложения							
--Вывести: Поля: Сайт, Приложение Строки: Маржа руб., Маржа %	
SELECT SUM((price_b2c_gross - cost_price) * quantity) AS margin_rub,
		SUM((price_b2c_gross - cost_price) * quantity) / sum((price_b2c_gross * quantity)) * 100 AS perc_marg,
		CASE WHEN sales_order::text LIKE '2051%' THEN 'САЙТ'
			WHEN sales_order::text LIKE '2061%' THEN 'ПРИЛОЖЕНИЕ'
			END AS channel
FROM t_orders 
WHERE date_create >= '2022-08-01' AND date_create < '2022-09-01'
GROUP BY channel;
