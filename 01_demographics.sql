-- 01. Демография клиентов
-- Вопрос 1: Каков демографический профиль клиентов банка
-- и как он различается в зависимости от региона?
-- ============================================================
-- Показывает количество клиентов по регионам (a3) и полу (gender),
-- чтобы увидеть различия демографии по территориям.

SELECT a3 as region_name, gender, count(client_id) as total_client from 
mart_clients mc join district d on mc.district_id=d.district_id

group by gender, a3
order by 1;

