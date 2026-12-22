-- 02. Развитие банка по годам и месяцам
-- Вопрос 2: Как банк развивался на протяжении лет?
-- ============================================================
-- Группирует кредиты по году и месяцу выдачи (start_date),
-- считает количество кредитов и сумму — видно тренд и сезонность.

Select extract(year from start_date) as year,
extract(month from start_date) as month, 
count(account_id),
sum(amount)
from mart_loans
group by 1,2
order by 1,2;
