CREATE OR REPLACE FUNCTION fnc_trg_person_update_audit()
    RETURNS trigger AS
$$
BEGIN
    INSERT INTO person_audit (type_event, row_id, name, age, gender, address)
    VALUES ('U', OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_update_audit
    AFTER UPDATE
    ON person
    FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_update_audit();

UPDATE person SET name = 'Bulat' WHERE id = 10;
UPDATE person SET name = 'Damir' WHERE id = 10;

-- ПРОВЕРКА
-- Ожидается 3 строки:
--   I | 10 | Damir
--   U | 10 | Damir   (OLD до переименования в Bulat)
--   U | 10 | Bulat   (OLD до переименования обратно в Damir)
SELECT * FROM person_audit ORDER BY created;

-- Ожидается 2 триггера: trg_person_insert_audit (INSERT), trg_person_update_audit (UPDATE)
SELECT trigger_name, event_manipulation, action_timing
FROM information_schema.triggers
WHERE event_object_table = 'person'
ORDER BY trigger_name;