Select a3 as Регион,
count(*) as Количество_клиентов
from district d join mart_clients mc
on d.district_id=mc.district_id
group by 1
order by 2 desc
