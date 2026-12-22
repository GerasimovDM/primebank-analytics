-- 10b. A/B-тест на уровне счетов (консервативно)
-- Единица анализа — счёт (account_id), метрика — средний чек
-- транзакций по счёту. Это устраняет кластеризацию транзакций
-- внутри одного клиента/счёта.
-- ============================================================
WITH account_card AS (
    SELECT DISTINCT ON (d.account_id)
           d.account_id,
           c.type
    FROM card c
    JOIN disp d ON c.disp_id = d.disp_id
    ORDER BY d.account_id, c.card_id
),
acct_stats AS (
    SELECT
        ac.type,
        mt.account_id,
        AVG(mt.amount) AS avg_check
    FROM account_card ac
    JOIN mart_trans mt ON ac.account_id = mt.account_id
    GROUP BY ac.type, mt.account_id
)
SELECT
    type,
    COUNT(*)                       AS n_accounts,
    ROUND(AVG(avg_check), 2)       AS mean_avg_check,
    ROUND(STDDEV_SAMP(avg_check), 2) AS sd_avg_check
FROM acct_stats
GROUP BY type
ORDER BY type

