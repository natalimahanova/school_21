-- CREATE INDEX по умолчанию создаёт именно BTree

--поле pizzeria_id - внешний ключ на таблицу pizzeria
CREATE INDEX idx_menu_pizzeria_id ON menu (pizzeria_id) ;
--поле person_id - внешний ключ на таблицу person
CREATE INDEX idx_person_visits_person_id ON person_visits (person_id) ;
--поле pizzeria_id - внешний ключ на таблицу pizzeria
CREATE INDEX idx_person_visits_pizzeria_id ON person_visits (pizzeria_id) ;
--поле person_id - внешний ключ на таблицу person
CREATE INDEX idx_person_order_person_id ON person_order (person_id) ;
--поле menu_id - внешний ключ на таблицу menu
CREATE INDEX idx_person_order_menu_id ON person_order (menu_id) ;

SELECT indexname, 
       tablename
FROM pg_indexes
WHERE indexname LIKE 'idx_%'
ORDER BY tablename;