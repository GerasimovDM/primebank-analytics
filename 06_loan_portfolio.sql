-- 06. Кредитный портфель и сегменты
-- Вопрос 6: Каков кредитный портфель и как он распределяется
-- по целям и клиентским сегментам?
-- ============================================================
-- 6.1. Портфель по статусам (Running / Paid / Defaulted)
-- Показывает распределение суммы и количества кредитов по статусам
Select status_desc, 
count(*) as Количесвто_кретиов,
sum(amount) as Сумма_кредитов
from mart_loans
group by 1
order by 3 desc;

-- 6.2. Портфель по полу клиента (клиентский сегмент)
-- Сравнивает статусы кредитов у мужчин и женщин
Select status_desc, gender,
count(*) as Количесвто_кретиов,
sum(amount) as Сумма_кредитов
from mart_loans ml join disp d
on ml.account_id = d.account_id
join mart_clients mc
on d.client_id=mc.client_id
group by 1,2
order by 3 desc;
