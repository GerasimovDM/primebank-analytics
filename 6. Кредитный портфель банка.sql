Select status_desc, 
count(*) as Количесвто_кретиов,
sum(amount) as Сумма_кредитов
from mart_loans
group by 1
order by 3 desc