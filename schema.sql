DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(150) UNIQUE NOT NULL,
    department  VARCHAR(50)  NOT NULL,
    age         INT NOT NULL CHECK (age BETWEEN 21 AND 60), 
    gender      VARCHAR(10)  NOT NULL,
    hire_date   DATE NOT NULL
);

WITH base_generation AS (
    SELECT
        gs,
        /* 1: Gender */
        CASE WHEN random() < 0.53 THEN 'Male' ELSE 'Female' END AS gender,

        /* 2: Age (21-60) */
        CASE 
            WHEN random() < 0.40 THEN floor(random()*10 + 21)::int 
            WHEN random() < 0.75 THEN floor(random()*15 + 31)::int 
            ELSE floor(random()*15 + 46)::int                      
        END AS age,

        /* 3: Base Surname List */
        (ARRAY['Aliyev','Hasanov','Guliyev','Mammadov','Karimov',
               'Huseynov','Ismayilov','Ibrahimov','Rahimov','Mustafayev',
               'Agayev','Gojayev','Jafarov','Kazimov','Nuriyev',
               'Safarov','Shukurov','Yusifov','Valiyev','Zeynalov'
        ])[floor(random()*20)+1] AS base_surname
    FROM generate_series(1, 4000) gs
),

logic_assignment AS (
    SELECT
        gs,
        gender,
        age,
        /* 4: Department Logic */
        CASE 
            WHEN random() < 0.42 THEN 'Customer Support' 
            WHEN random() < 0.65 THEN 'Operations'
            WHEN random() < 0.83 THEN 'IT'
            WHEN random() < 0.92 THEN 'Finance'
            ELSE 'HR'
        END AS department,

        /* 5: First Names */
        CASE 
            WHEN gender = 'Male' THEN 
                (ARRAY['Murad','Elvin','Orkhan','Kamran','Rashad','Emin','Farid','Samir','Tural','Anar',
                       'Rauf','Nijat','Ilkin','Vusal','Javid','Kanan','Ramin','Emil','Zaur','Rovshan'
                ])[floor(random()*20)+1]
            ELSE 
                (ARRAY['Aysel','Nigar','Lala','Gunel','Narmin','Sabina','Aynur','Zahra','Ulker','Sevil',
                       'Aytaj','Jale','Sona','Shahla','Khadija','Gulnar','Arzu','Afag','Leyla','Pari'
                ])[floor(random()*20)+1]
        END AS first_name,

        /* 6: Surname Suffix Logic */
        CASE 
            WHEN gender = 'Male' THEN base_surname
            ELSE base_surname || 'a'
        END AS last_name,

        /* 7: Hire Date (>= January 10, 1992) */
        GREATEST(
            '1992-01-10'::DATE, 
            CURRENT_DATE - floor(random() * ((age - 21) * 365 + 1))::int
        ) AS hire_date
    FROM base_generation
),

final_processing AS (
    SELECT 
        *,
        /* 8: Email Ranking */
        ROW_NUMBER() OVER (
            PARTITION BY first_name, last_name 
            ORDER BY hire_date ASC, gs ASC
        ) AS name_counter
    FROM logic_assignment
)

INSERT INTO employees (first_name, last_name, email, department, age, gender, hire_date)
SELECT 
    first_name,
    last_name,
    CASE 
        WHEN name_counter = 1 THEN lower(first_name || '.' || last_name || '@abb-bank.az')
        ELSE lower(first_name || '.' || last_name || name_counter || '@abb-bank.az')
    END,
    department,
    age,
    gender,
    hire_date
FROM final_processing;

SELECT * FROM employees;
