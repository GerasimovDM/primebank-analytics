Select status_desc, gender,
count(*) as Количесвто_кретиов,
sum(amount) as Сумма_кредитов
from mart_loans ml join disp d
on ml.account_id = d.account_id
join mart_clients mc
on d.client_id=mc.client_id
group by 1,2
order by 3 desc