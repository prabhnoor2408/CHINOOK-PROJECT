--1. Which are the 10 best-selling tracks?
--HERE TRACK_ID IS USED BECAUSE SAME TRACK NAMES MAY HAVE DIFFERENT TRACK ID AND
--IF WE GROUP ONLY BY NAME IT WILL ADD SALES OF DIFFERNT TRACK IDS
SELECT t.track_id,t.name,SUM(i.quantity) AS quantity_sold,SUM(i.unit_price*i.quantity) AS total_revenue
FROM invoice_line i LEFT JOIN track t
ON i.track_id=t.track_id
GROUP BY t.track_id,t.name
ORDER BY quantity_sold DESC, total_revenue DESC 
LIMIT 10;


--2.Which country generates the most revenue?
SELECT billing_country, SUM(total) AS revenue_by_country
FROM invoice
GROUP BY billing_country
ORDER BY revenue_by_country DESC
LIMIT 1;

--3.Who is the top-performing sales employee?
select * from employee where title like '%Sales%'
select * from customer

SELECT e.employee_id,e.first_name,e.last_name,e.title,count(*) AS performance_count,SUM(i.total) AS revenue
FROM employee e INNER JOIN customer c
ON c.support_rep_id=e.employee_id
INNER JOIN invoice i
ON i.customer_id=c.customer_id
GROUP BY e.employee_id
ORDER BY revenue DESC, performance_count DESC
LIMIT 1;
