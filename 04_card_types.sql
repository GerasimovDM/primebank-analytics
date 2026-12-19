-- 04. Типы карт: популярность и оборот
-- Вопрос 4: Какие типы карт чаще всего используются
-- и какова прибыльность бизнеса по картам?
-- ============================================================
-- Считает количество карт по типу (type) и их долю,
-- а также оборот транзакций по типам карт.

with card_count as(
select type, 
count(*) as Количество_карт,
round(count(*)*100/sum(count(*)) over (),2) as Процент
from card
group by 1),

card_sums as(
select c.type, sum(amount) as сумма_транзакций,
round(avg(amount),2) as сред_сумм_транк
from card c join disp d 
on c.disp_id=d.disp_id
join mart_trans mt
on mt.account_id=d.account_id
group by 1)

select * from card_count cc join card_sums cs 
on cc.type=cs.type
order by 2 desc
