DROP TABLE IF EXISTS mart_clients;

CREATE TABLE mart_clients AS
WITH safe_clients AS (
    SELECT client_id, district_id, birth_number
    FROM client
    WHERE birth_number ~ '^[0-9]{6}$'
),
parsed AS (
    SELECT
        client_id,
        district_id,
        TO_DATE(
            (SUBSTRING(birth_number FROM 1 FOR 2)::INT + 1900)::TEXT ||
            LPAD(
                CASE
                    WHEN SUBSTRING(birth_number FROM 3 FOR 2)::INT > 50
                    THEN (SUBSTRING(birth_number FROM 3 FOR 2)::INT - 50)::TEXT
                    ELSE SUBSTRING(birth_number FROM 3 FOR 2)
                END, 2, '0'
            ) ||
            SUBSTRING(birth_number FROM 5 FOR 2),
            'YYYYMMDD'
        ) AS birth_date,
        CASE
            WHEN SUBSTRING(birth_number FROM 3 FOR 2)::INT > 50 THEN 'Woman'
            ELSE 'Man'
        END AS gender
    FROM safe_clients
)
SELECT
    client_id,
    district_id,
    birth_date,
    gender,
    EXTRACT(YEAR FROM AGE(DATE '1998-12-31', birth_date))::INT AS age,
    CASE
        WHEN EXTRACT(YEAR FROM AGE(DATE '1998-12-31', birth_date)) < 40 THEN 'до 40 лет'
        WHEN EXTRACT(YEAR FROM AGE(DATE '1998-12-31', birth_date)) BETWEEN 40 AND 59 THEN '40-59 лет'
        WHEN EXTRACT(YEAR FROM AGE(DATE '1998-12-31', birth_date)) BETWEEN 60 AND 79 THEN '60-79 лет'
        ELSE '80+ лет'
    END AS age_group
FROM parsed;
