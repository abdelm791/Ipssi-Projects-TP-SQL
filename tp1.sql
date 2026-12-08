1.  SELECT 
    salesman_id,
    name as nom,  
    city as ville, 
    commission 
FROM salesman 
WHERE 
   city IN ("Paris", "Rome");

2.  SELECT
    ord_no,
    purch_amt,
    ord_date,
    customer_id,
    salesman_id
FROM
    orders
WHERE
    purch_amt BETWEEN 500 AND 4000 AND purch_amt NOT IN(948.50, 1983.43);

3. SELECT
    c.cust_name AS CLIENT,
    c.city AS "Ville du Client",
    s.name AS Vendeur,
    s.city AS "Ville du Vendeur",
    s.commission
FROM
    salesman AS s
INNER JOIN customer AS c
ON
    c.salesman_id = s.salesman_id WHERE s.city <> c.city AND s.commission > 0.12;

4.  SELECT 
    o.ord_no,
    o.ord_date,
    o.purch_amt,
    c.cust_name AS "Nom du client",
    c.grade,
    s.name AS "Vendeur",
    s.commission
FROM orders o
INNER JOIN customer c 
    ON o.customer_id = c.customer_id
INNER JOIN salesman s 
    ON o.salesman_id = s.salesman_id;

5. SELECT *
FROM salesman
NATURAL JOIN customer
NATURAL JOIN orders;

6.  SELECT 
    c.cust_name,
    c.city,
    o.ord_no,
    o.ord_date,
    o.purch_amt
FROM customer c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
ORDER BY o.ord_date ASC;

