# 🏦 Loan Approval & Credit Risk Analysis System

## 📌 Project Overview

This project is a **SQL-based Loan Approval & Credit Risk Analysis System** designed to manage applicant data, loan details, and credit scores.
It analyzes financial data to determine whether a loan should be **approved, rejected, or reviewed** based on risk factors.

---

## 🎯 Objectives

* Store applicant, loan, and credit score data
* Perform data analysis using SQL
* Identify high-risk and low-risk applicants
* Automate loan approval decisions

---

## 🗂️ Database Structure

### 1. Applicants Table

* Stores personal details
* Columns: `applicant_id`, `name`, `age`, `income`, `city`

### 2. Loans Table

* Stores loan-related data
* Columns: `loan_id`, `applicant_id`, `loan_amount`, `loan_type`, `existing_debt`

### 3. Credit Scores Table

* Stores credit score information
* Columns: `applicant_id`, `credit_score`

---

## ⚙️ Features Implemented

### 🔹 CRUD Operations

* Insert, Update, Delete, and Retrieve data

### 🔹 JOIN Operations

* Combine multiple tables using `INNER JOIN`

### 🔹 Subqueries

* Analyze data like above-average income and credit score

### 🔹 Operators

* AND, OR, BETWEEN for filtering

### 🔹 Wildcards

* Pattern matching using `LIKE`

### 🔹 CASE Statement

* Used for:

  * Risk Analysis
  * Loan Approval Decision

### 🔹 Views

* Created reusable virtual tables (`loan_summary`)

### 🔹 Stored Procedures

* Automates retrieval of high-risk applicants

### 🔹 Triggers

* Ensures valid credit score range (300–850)

### 🔹 Group By & Having

* Aggregates data (average income, loan per city)

### 🔹 EMI Calculation

* Calculates interest and monthly EMI

---

## 🧠 Loan Approval Logic

| Condition                             | Result   |
| ------------------------------------- | -------- |
| Credit Score > 700 AND Income > 50000 | Approved |
| Credit Score between 650–700          | Review   |
| Credit Score < 650                    | Rejected |

---

## 📊 Final Output

The system generates:

* Applicant financial summary
* Credit risk level (Low / Medium / High)
* Loan approval status

---

## 💻 Technologies Used

* SQL (MySQL)

---

## 🚀 How to Run

1. Open MySQL / SQL environment
2. Run the provided SQL script
3. Execute queries step by step
4. View outputs for analysis

---

## 📌 Future Enhancements

* Add Primary & Foreign Keys
* Build Frontend UI (HTML/CSS/JS)
* Integrate with Backend (Python / Java)
* Real-time loan approval dashboard

---

## 👩‍💻 Author

**Abinaya Annadurai**

---

## ⭐ Conclusion

This project demonstrates how SQL can be used to **analyze financial data and automate decision-making** in real-world banking systems.
