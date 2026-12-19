-- Задание 2. Работа с SQL

-- Задача 1
-- Надо по таблице SAP_Operations посчитать по каждому материалу
-- суммарное количество и общую сумму, и вывести материалы
-- от самой большой суммы к меньшей.

SELECT
    MaterialCode,
    SUM(Quantity) AS TotalQuantity,
    SUM(Amount) AS TotalAmount
FROM SAP_Operations
GROUP BY MaterialCode
ORDER BY TotalAmount DESC;

-- Логика:
-- GROUP BY MaterialCode нужен, чтобы все строки с одним и тем же материалом
-- собрались в одну группу. Потом SUM(Quantity) и SUM(Amount) считают итоги
-- уже внутри этой группы.
-- ORDER BY TotalAmount DESC сортирует результат по общей сумме,
-- начиная с самой большой.


-- Задача 2
-- Тут надо соединить SAP и 1C по документу и материалу,
-- а потом оставить только те строки, где суммы не совпадают.

SELECT
    s.DocumentNumber,
    s.MaterialCode,
    s.Amount AS SAP_Amount,
    o.Amount AS OneC_Amount
FROM SAP_Operations s
JOIN OneC_Operations o
    ON s.DocumentNumber = o.DocumentNumber
   AND s.MaterialCode = o.MaterialCode
WHERE s.Amount <> o.Amount;

-- Логика:
-- JOIN берёт только те записи,
-- которые есть в обеих таблицах, как и требуется в задании.
-- В ON указываю сразу два условия, потому что сопоставлять нужно
-- по паре «документ + материал».
-- WHERE s.Amount <> o.Amount убирает строки, где суммы одинаковые,
-- и в результате остаются только расхождения.
-- AS просто переименовывает столбцы, чтобы было понятно,
-- какая сумма из SAP, а какая из 1C.