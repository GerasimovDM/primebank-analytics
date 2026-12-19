DROP TABLE IF EXISTS mart_clients;

CREATE TABLE mart_clients AS
WITH safe_clients AS (
    SELECT client_id, district_id, birth_number
    FROM client
    WHERE birth_number ~ '^[0-9]{6}$'
)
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
    END AS gender,
    EXTRACT(YEAR FROM AGE(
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
        )
    )) AS age
FROM safe_clients;
