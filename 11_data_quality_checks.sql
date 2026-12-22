-- 11. Проверки качества данных (Data Quality Checks)
-- Проверяем отсутствие fan-out при JOIN, уникальность ключей,
-- полноту данных в витринах и сверку контрольных сумм.
-- ============================================================

-- 11.1. Fan-out при связи card → disp → mart_trans
-- Сравниваем «сырые» строки и уникальные trans_id по типам карт.
-- Ожидание: raw_rows = distinct_trans (дублирования нет).
SELECT
    c.type,
    COUNT(*)                    AS raw_rows,
    COUNT(DISTINCT mt.trans_id) AS distinct_trans
FROM card c
JOIN disp d ON c.disp_id = d.disp_id
JOIN mart_trans mt ON d.account_id = mt.account_id
GROUP BY c.type
ORDER BY c.type;

-- 11.2. Счета с картами разных типов (риск двойного попадания в A/B)
-- Ожидание: 0 строк.
SELECT
    d.account_id,
    COUNT(DISTINCT c.type) AS types
FROM card c
JOIN disp d ON c.disp_id = d.disp_id
GROUP BY d.account_id
HAVING COUNT(DISTINCT c.type) > 1
ORDER BY types DESC
LIMIT 20;

-- 11.3. Уникальность client_id в mart_clients (сторона «один» для 1:*)
-- Ожидание: 0 строк.
SELECT client_id, COUNT(*) AS cnt
FROM mart_clients
GROUP BY client_id
HAVING COUNT(*) > 1;

-- 11.4. Уникальность account_id в account (сторона «один»)
-- Ожидание: 0 строк.
SELECT account_id, COUNT(*) AS cnt
FROM account
GROUP BY account_id
HAVING COUNT(*) > 1;

-- 11.5. Полнота client_id в mart_loans (после UPDATE по OWNER)
-- Ожидание: 0.
SELECT COUNT(*) AS loans_without_client
FROM mart_loans
WHERE client_id IS NULL;

-- 11.6. Контрольные суммы по кредитному портфелю
-- Ожидание: 682 кредита, 103 261 740 крон.
SELECT
    COUNT(*)     AS total_loans,
    SUM(amount)  AS total_amount
FROM mart_loans;

-- 11.7. Дубли по loan_id / trans_id в витринах
-- Ожидание: 0 строк в обоих запросах.
SELECT loan_id, COUNT(*) AS cnt
FROM mart_loans
GROUP BY loan_id
HAVING COUNT(*) > 1;

SELECT trans_id, COUNT(*) AS cnt
FROM mart_trans
GROUP BY trans_id
HAVING COUNT(*) > 1;

-- 11.8. Диапазон возраста в mart_clients (после пересчёта на 1998-12-31)
-- Ожидание: min ~18–20, max ~90, avg ~45 (без аномалий 115 лет).
SELECT
    MIN(age) AS min_age,
    MAX(age) AS max_age,
    ROUND(AVG(age), 2) AS avg_age
FROM mart_clients;
