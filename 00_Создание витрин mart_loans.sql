DROP TABLE IF EXISTS mart_trans;

CREATE TABLE mart_trans AS
SELECT
    trans_id,
    account_id,
    date::DATE AS trans_date,
    type,
    operation,
    amount::NUMERIC AS amount,
    balance::NUMERIC AS balance
FROM trans
WHERE trans_id IS NOT NULL;
