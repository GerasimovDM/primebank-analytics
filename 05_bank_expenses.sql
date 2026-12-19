Select sum(amount) as Сумма_снятий,
count(*) as Количество_операций
from mart_trans
where operation = 'Withdrawal in cash'

