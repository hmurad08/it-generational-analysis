# IT Generational Analysis

This project was created as a sample task to demonstrate database design, data generation, and data analysis skills using PostgreSQL and Python.

## Project Description

The bank currently employs 4000 people. Based on this information, a sample HR database was created and employees working in the IT department were analyzed according to their age groups.

The analysis classifies IT employees into:
- Generation X : Ages 46–60
- Generation Y : Ages 30–45
- Generation Z : Ages 21–29

and calculates the percentage distribution of each generation.

---

## Database Structure

The database was created using PostgreSQL and contains a single table:

**employees**

| Column Name   | Description |
|--------------|------------|
| employee_id  | Primary key |
| first_name   | Employee first name |
| last_name    | Employee last name |
| email        | Unique corporate email |
| department   | Department name |
| age          | Employee age (21–60) |
| gender       | Male / Female |
| hire_date    | Employment start date |

The database contains **4000 synthetic employee records** generated using SQL logic.

---

## Database Logic & Integrity
The database was generated using PostgreSQL with specific business rules to ensure high data quality and historical accuracy:

1. Historical Timeline Logic
Bank Foundation: All hire_date values are restricted to be on or after January 10, 1992, the official founding date of ABB Bank.

Employment Eligibility: The script ensures no employee is hired before they turn 21 years old. This is handled by a GREATEST function comparing the founding date against the employee's birth year.

2. Smart Email Generation 
The Conflict: In a pool of 4,000 people, name duplicates (e.g., "Murad Hasanov") are inevitable.

The Logic: We used a ROW_NUMBER() window function partitioned by name and ordered by hire date.

The Result: The person who joined the bank first gets the "clean" email (murad.hasanov@abb-bank.az), while subsequent hires receive a numbered suffix (murad.hasanov2@...). This mimics real-world corporate IT systems.

3. Cultural & Demographic Accuracy
Naming Conventions: Surnames are dynamically adjusted based on gender (e.g., "Aliyev" for males and "Aliyeva" for females).

Department Distribution: To reflect a realistic banking structure, the data follows a specific priority weight:

Customer Support (Largest)
Operations
IT
Finance
HR (Smallest)

---

## Technologies Used

- Database: PostgreSQL (Data generation and seniority-based email logic).
- Analysis: Python (Pandas).
- Visualization: Seaborn & Matplotlib.

---

## Analysis Steps

1. Export employee data from PostgreSQL to CSV format
2. Load data using Pandas
3. Filter IT department employees
4. Classify employees by generation based on age
5. Calculate percentage distribution
6. Visualize results using a bar chart

---

## Project Files

- `schema.sql` – Database schema and data generation script
- `employees.csv` – Exported employee data
- `IT_Generational_Analysis.ipynb` – Python analysis notebook
- `requirements.txt` – Required Python libraries

