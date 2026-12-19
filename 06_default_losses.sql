select sum(amount) as Потери_банка,
min(amount) as Мин_сумма_кредита,
max(amount) as Макс_сумма_кредита,
round(avg(amount),2) as Сред_сумма_кредита,
min(duration_month) as Мин_срок_кредита,
max(duration_month) as Макс_срок_кредита,
round(avg(duration_month),2) as Сред_срок_кредита
from mart_loans 
where status_desc = 'Defaulted'
