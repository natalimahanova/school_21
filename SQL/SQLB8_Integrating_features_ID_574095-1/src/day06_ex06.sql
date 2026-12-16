/*
Последовательность (Sequence) в PostgreSQL — это специальный объект базы данных, 
который генерирует уникальные числовые значения по запросу. 
Обычно она используется для автоматического создания значений первичного ключа, 
избавляя от необходимости вручную придумывать уникальные идентификаторы.
*/

--1
drop sequence seq_person_discounts;
create sequence seq_person_discounts start 1 ;

--2
select setval('seq_person_discounts', (select count(*) from person_discounts)) ;

--3
alter table person_discounts
alter column id 
set default nextval('seq_person_discounts') ;

-- 1. Текущее состояние последовательности
select last_value, is_called
from seq_person_discounts;

-- 2. DEFAULT привязан к последовательности?
SELECT column_name, column_default
FROM information_schema.columns
WHERE table_name = 'person_discounts' AND column_name = 'id';

-- 3. Что вернёт nextval (осторожно: это "съест" одно значение!)
SELECT nextval('seq_person_discounts');
--вернуть чтобы не было 17 дальше
SELECT setval('seq_person_discounts', (SELECT COUNT(*) FROM person_discounts));


BEGIN;

INSERT INTO person_discounts (person_id, pizzeria_id, discount)
SELECT p.id, pz.id, 0
FROM person p
CROSS JOIN pizzeria pz
WHERE NOT EXISTS (
    SELECT 1 FROM person_discounts pd
    WHERE pd.person_id = p.id AND pd.pizzeria_id = pz.id
)
LIMIT 1
RETURNING id; -- 16

ROLLBACK;
