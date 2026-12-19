SELECT sum(amount) as Общий_оборот, 
count(trans_id) as Количество_операций, 
round(avg(amount),2) as Средний_чек_операции,
round(((count(*) filter (where operation = 'Withdrawal in cash'))*100.0/count(*)),2)
as Доля_наличных_по_количеству,
round((sum(amount) filter (where operation = 'Withdrawal in cash')*100/sum(amount)),2)
as Доля_наличных_по_сумме,
round(avg(balance),2) as Средний_баланс

FROM mart_trans 
