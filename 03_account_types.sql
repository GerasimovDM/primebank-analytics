-- 03. Типы счетов: популярность и прибыльность
-- Вопрос 3: Какие типы счетов наиболее распространены
-- и чем отличаются по использованию/прибыльности?
-- ============================================================
-- Считает количество счетов по частоте обслуживания (frequency)
-- и их долю от общего числа.

WITH account_counts as(
select frequency, count(*) as total_accounts, 
round(count(*)*100/sum(count(*)) over (),2)  as percent
from account 
group by 1),

transaction_sums AS ( 
select frequency, sum(amount) as total_sum,
round(avg(amount),2)  as avg_sum
from account a join mart_trans mt
on a.account_id=mt.account_id
group by frequency)

select ac.frequency, total_accounts, percent, total_sum,
avg_sum from account_counts ac join transaction_sums ts
on ac.frequency=ts.frequency
order by 2 desc

