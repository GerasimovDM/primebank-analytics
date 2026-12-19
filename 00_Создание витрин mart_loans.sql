DROP TABLE IF EXISTS mart_loans;

CREATE TABLE mart_loans AS
SELECT
    loan_id,
    account_id,
    TO_DATE(date, 'YYMMDD') AS start_date,
    amount::NUMERIC AS amount,
    duration::INT AS duration_month,
    CASE
        WHEN status = 'A' THEN 'Paid'
        WHEN status = 'B' THEN 'Defaulted'
        WHEN status = 'C' THEN 'Running'
        WHEN status = 'D' THEN 'Running'
        ELSE 'Unknown'
    END AS status_desc
FROM loan;
