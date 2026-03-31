CREATE DATABASE loan_system;
USE loan_system;
CREATE TABLE applicants (
    applicant_id INT,
    name VARCHAR(50),
    age INT,
    income INT,
    city VARCHAR(50)
);

CREATE TABLE loans (
    loan_id INT,
    applicant_id INT,
    loan_amount INT,
    loan_type VARCHAR(30),
    existing_debt INT
);

CREATE TABLE credit_scores (
    applicant_id INT,
    credit_score INT
);

INSERT INTO applicants VALUES
(1, 'Arun', 25, 30000, 'Chennai'),
(2, 'Divya', 30, 45000, 'Trichy'),
(3, 'Karthik', 28, 50000, 'Madurai'),
(4, 'Priya', 35, 60000, 'Chennai'),
(5, 'Vijay', 40, 70000, 'Coimbatore'),
(6, 'Anu', 22, 25000, 'Salem'),
(7, 'Ravi', 33, 48000, 'Chennai'),
(8, 'Meena', 29, 52000, 'Erode'),
(9, 'Suresh', 45, 80000, 'Trichy'),
(10, 'Latha', 31, 55000, 'Chennai');

INSERT INTO loans VALUES
(101, 1, 200000, 'Personal', 50000),
(102, 2, 300000, 'Home', 100000),
(103, 3, 150000, 'Car', 40000),
(104, 4, 500000, 'Home', 200000),
(105, 5, 250000, 'Business', 80000),
(106, 6, 100000, 'Personal', 20000),
(107, 7, 350000, 'Car', 120000),
(108, 8, 220000, 'Personal', 50000),
(109, 9, 600000, 'Home', 300000),
(110, 10, 270000, 'Business', 90000);

INSERT INTO credit_scores VALUES
(1, 650),
(2, 720),
(3, 680),
(4, 750),
(5, 700),
(6, 620),
(7, 690),
(8, 710),
(9, 770),
(10, 730);

SELECT * FROM applicants;
SELECT * FROM loans;
SELECT * FROM credit_scores;

SELECT a.name, a.income, l.loan_amount
FROM applicants a
JOIN loans l ON a.applicant_id = l.applicant_id;

SELECT a.name, c.credit_score, l.loan_amount
FROM applicants a
JOIN credit_scores c ON a.applicant_id = c.applicant_id
JOIN loans l ON a.applicant_id = l.applicant_id;

SELECT name, income
FROM applicants
WHERE income > (SELECT AVG(income) FROM applicants);

SELECT applicant_id, credit_score
FROM credit_scores
WHERE credit_score > (SELECT AVG(credit_score) FROM credit_scores);

UPDATE applicants
SET income = 60000
WHERE applicant_id = 1
limit 1;

DELETE FROM loans
WHERE loan_id = 106
limit 1;

SELECT * FROM applicants;

SELECT * FROM applicants
WHERE income > 40000 AND city = 'Chennai';

SELECT * FROM applicants
WHERE city = 'Chennai' OR city = 'Trichy';

SELECT * FROM applicants
WHERE income BETWEEN 30000 AND 60000;

SELECT * FROM applicants
WHERE name LIKE 'A%';

SELECT * FROM applicants
WHERE city LIKE '%i';

SELECT a.name, a.income, c.credit_score, l.loan_amount,
CASE
    WHEN c.credit_score > 700 AND a.income > 50000 THEN 'Low Risk'
    WHEN c.credit_score BETWEEN 650 AND 700 THEN 'Medium Risk'
    ELSE 'High Risk'
END AS risk_level
FROM applicants a
JOIN credit_scores c ON a.applicant_id = c.applicant_id
JOIN loans l ON a.applicant_id = l.applicant_id;