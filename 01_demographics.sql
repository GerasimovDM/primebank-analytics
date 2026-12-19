SELECT a3 as region_name, gender, count(client_id) as total_client from 
mart_clients mc join district d on mc.district_id=d.district_id

group by gender, a3
order by 1

