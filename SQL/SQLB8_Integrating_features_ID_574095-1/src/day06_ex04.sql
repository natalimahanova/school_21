alter table person_discounts
drop constraint ch_nn_person_id ;

alter table person_discounts
drop constraint ch_nn_pizzeria_id ;

alter table person_discounts
drop constraint ch_nn_discount ;

alter table person_discounts
alter column discount drop default ;

alter table person_discounts
drop constraint ch_range_discount ;


--1
alter table person_discounts
add constraint ch_nn_person_id
check (person_id is not null) ;
--2
alter table person_discounts
add constraint ch_nn_pizzeria_id
check (pizzeria_id is not null) ;
--3
alter table person_discounts
add constraint ch_nn_discount
check (discount is not null) ;
-- 4
alter table person_discounts
alter column discount set default 0.00 ;
--5
alter table person_discounts
add constraint ch_range_discount
check (discount between 0 and 100) ;


/*
CHECK	Проверка соответствия значения строки логическому условию	
ALTER TABLE t ADD CONSTRAINT chk_age CHECK (age BETWEEN 0 AND 150);

NOT NULL	Запрет столбцу принимать значение NULL	
ALTER TABLE t ALTER COLUMN name SET NOT NULL;

UNIQUE	Уникальность значений одного или нескольких столбцов	
ALTER TABLE t ADD CONSTRAINT uq_email UNIQUE (email);

PRIMARY KEY	Первичный ключ (UNIQUE + NOT NULL)	
ALTER TABLE t ADD CONSTRAINT pk_t PRIMARY KEY (id);

FOREIGN KEY	Ссылочная целостность на родительскую таблицу	
ALTER TABLE t ADD CONSTRAINT fk_t_person_id FOREIGN KEY (person_id) REFERENCES person(id);

EXCLUDE	Запрет «перекрытия» двух строк по указанному оператору	
CREATE TABLE booking (room int, period tsrange, EXCLUDE USING gist (room WITH =, period WITH &&));
*/