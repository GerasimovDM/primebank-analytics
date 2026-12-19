Select c.type as Тип, 
count(*) AS Количество_транзакицй 
from card c join disp d
on c.disp_id = d.disp_id
join mart_trans mt
on mt.account_id=d.account_id
group by 1
