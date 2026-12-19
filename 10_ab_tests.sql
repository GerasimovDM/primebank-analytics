-- 10. A/B-тесты (наблюдательные)
-- ============================================================
-- Сравнивает средний чек транзакций по типам карт:
--   gold vs classic, junior vs classic.
-- Для каждой группы считает n, mean, stddev;
-- SE, Z-статистика, lift и p-value считаются в Excel.
-- Оговорка: без рандомизации возможны конфаундеры.

select c.type,
count(trans_id) as n,
round(avg(amount),2) as mean,
round(stddev_samp(amount),2) as stddev
from card c join disp d
on c.disp_id=d.disp_id
join mart_trans mt
on mt.account_id=d.account_id
group by c.type

