Select extract(year from start_date) as year,
extract(month from start_date) as month, 
count(account_id),
sum(amount)
from mart_loans
group by 1,2
order by 1,2
