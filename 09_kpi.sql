-- 09. KPI банка (ключевые метрики)
-- ============================================================
-- 9.1. Транзакционные KPI (mart_trans)
SELECT sum(amount) as Общий_оборот, 
count(trans_id) as Количество_операций, 
round(avg(amount),2) as Средний_чек_операции,
round(((count(*) filter (where operation = 'Withdrawal in cash'))*100.0/count(*)),2)
as Доля_наличных_по_количеству,
round((sum(amount) filter (where operation = 'Withdrawal in cash')*100/sum(amount)),2)
as Доля_наличных_по_сумме,
round(avg(balance),2) as Средний_баланс
FROM mart_trans;

-- 9.2. Клиентские KPI (mart_clients + disp + mart_loans + mart_trans)
with total as(
select count(*) as Общее_число_клиентов,
round(avg(age),2) as Сред_возраст,
round((count(gender) filter (where gender = 'Man'))*100.0/count(gender),2)
as Доля_мужчин,
round((count(gender) filter (where gender = 'Woman'))*100.0/count(gender),2)
as Доля_женщин
from mart_clients),

loan as(
select count(distinct d.client_id) as Клиенты_с_кредитом
from mart_loans ml join disp d
on ml.account_id=d.account_id),

active as(
 select count(DISTINCT d.client_id) as Активные_клиенты
from mart_trans t join disp d 
on t.account_id = d.account_id)

select
    Общее_число_клиентов,
    Сред_возраст,
    Доля_мужчин,
    Доля_женщин,
    Клиенты_с_кредитом,
    ROUND(Клиенты_с_кредитом * 100.0 / NULLIF(Общее_число_клиентов, 0), 2) AS Доля_с_кредитом,
    Активные_клиенты,
    ROUND(Активные_клиенты * 100.0 / NULLIF(Общее_число_клиентов, 0), 2) AS Доля_активных
FROM total t
CROSS JOIN loan l
CROSS JOIN active a;

-- 9.3 KPI: кредитный портфель (mart_loans)
Select sum(amount) as Объём_портфеля,
count(loan_id) as Количество_кредитов ,
round(avg(amount),2) as Средний_чек ,
round(avg(duration_month),2) as Средний_срок,
round((count(*) filter (where status_desc='Defaulted'))*100.0/count(*),2) 
as Default_Rate_по_количеству,
round((sum(amount) filter (where status_desc='Defaulted'))*100.0/sum(amount),2) 
as Default_Rate_по_сумме,
percentile_cont(0.5) WITHIN GROUP (order by amount)::numeric as Медиана,
min(amount), max(amount),
percentile_cont(0.75) WITHIN GROUP (order by amount)::numeric as Перцентиль_75
from mart_loans;
