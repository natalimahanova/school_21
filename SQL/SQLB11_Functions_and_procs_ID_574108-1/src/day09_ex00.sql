-- Очистка для перезапуска
DROP TRIGGER IF EXISTS trg_person_insert_audit ON person;
DROP TRIGGER IF EXISTS trg_person_update_audit ON person;
DROP TRIGGER IF EXISTS trg_person_delete_audit ON person;
DROP TRIGGER IF EXISTS trg_person_audit ON person;

DROP FUNCTION IF EXISTS fnc_trg_person_insert_audit();
DROP FUNCTION IF EXISTS fnc_trg_person_update_audit();
DROP FUNCTION IF EXISTS fnc_trg_person_delete_audit();
DROP FUNCTION IF EXISTS fnc_trg_person_audit();

DROP FUNCTION IF EXISTS fnc_persons_female();
DROP FUNCTION IF EXISTS fnc_persons_male();
DROP FUNCTION IF EXISTS fnc_persons(varchar);
DROP FUNCTION IF EXISTS fnc_person_visits_and_eats_on_date(varchar, numeric, date);
DROP FUNCTION IF EXISTS func_minimum(numeric[]);
DROP FUNCTION IF EXISTS fnc_fibonacci(integer);

DROP TABLE IF EXISTS person_audit;

DELETE FROM person WHERE id = 10;

-- Основное решение
CREATE TABLE person_audit
(
    created    timestamp with time zone NOT NULL DEFAULT current_timestamp,
    type_event char(1)                  NOT NULL DEFAULT 'I',
    row_id     bigint                   NOT NULL,
    name       varchar,
    age        integer,
    gender     varchar,
    address    varchar,
    CONSTRAINT ch_type_event CHECK (type_event IN ('I', 'U', 'D'))
);

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit()
    RETURNS trigger AS
$$
BEGIN
    INSERT INTO person_audit (type_event, row_id, name, age, gender, address)
    VALUES ('I', NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_insert_audit
    AFTER INSERT
    ON person
    FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address)
VALUES (10, 'Damir', 22, 'male', 'Irkutsk');

-- ПРОВЕРКА
-- Ожидается 1 строка: I | 10 | Damir | 22 | male | Irkutsk
SELECT * FROM person_audit ORDER BY created;

-- Ожидается 1 строка: trg_person_insert_audit | INSERT | AFTER | ROW
SELECT trigger_name, event_manipulation, action_timing, action_orientation
FROM information_schema.triggers
WHERE event_object_table = 'person';

-- Ожидается: ch_type_event | CHECK ((type_event = ANY (ARRAY['I'::bpchar, 'U'::bpchar, 'D'::bpchar])))
SELECT conname, pg_get_constraintdef(oid)
FROM pg_constraint
WHERE conrelid = 'person_audit'::regclass AND contype = 'c';