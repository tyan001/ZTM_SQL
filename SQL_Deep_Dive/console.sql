-- Select statement to filter Mayumi Schueller
SELECT first_name, last_name
FROM employees
/*
 filter on first name AND last name to fetch the specific variables
 */
WHERE first_name = 'Mayumi'
  AND last_name = 'Schueller';

SELECT first_name
FROM employees
WHERE gender = 'F';

SELECT first_name, last_name, gender, hire_date
FROM employees
WHERE (first_name = 'Georgi'
    AND last_name = 'Facello'
    AND hire_date = '1986-06-26')
   OR (first_name = 'Bezalel'
    AND last_name = 'Simmel');

-- Excercise -----------------------------------------------
/*
 How many female customers do we have from the state of Oregon (OR)
 AND New York (NY). Looking at store DB
 */
SELECT customerid, state, gender
FROM customers
WHERE state = 'OR' AND gender = 'F'
   OR state = 'NY' AND gender = 'F';

SELECT customerid, state, gender
FROM customers
WHERE (state = 'OR'
    OR state = 'NY')
  AND gender = 'F';

/*
 How many customers aren't 55.Looking at store DB
 */
SELECT COUNT(customerid)
FROM customers
WHERE NOT age >= 55;

-----------------------------------------------------------
