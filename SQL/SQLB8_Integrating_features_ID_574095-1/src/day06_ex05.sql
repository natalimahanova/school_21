comment on table person_discounts is null ;
comment on column person_discounts.id is null ;
comment on column person_discounts.person_id is null ;
comment on column person_discounts.pizzeria_id is null ;
comment on column person_discounts.discount is null ;

comment on table person_discounts is 'Скидки для каждого клиента в соответствии с количеством заказов' ;
comment on column person_discounts.id is 'Первичный ключ скидки' ;
comment on column person_discounts.person_id is 'Внешний ключ ссылающийся на id клиента' ;
comment on column person_discounts.pizzeria_id is 'Внешний ключ ссылающийся на id пиццерии, где у клиента скидка' ;
comment on column person_discounts.discount is 'Размер скидки' ;

SELECT
    cols.column_name,
    pg_catalog.col_description(c.oid, cols.ordinal_position::int) AS column_comment
FROM
    information_schema.columns cols
JOIN
    pg_catalog.pg_class c ON c.relname = cols.table_name
WHERE
    cols.table_name = 'person_discounts';