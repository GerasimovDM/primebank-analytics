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
from mart_loans