CREATE OR REPLACE FUNCTION fnc_trg_person_delete_audit()
    RETURNS trigger AS
$$
BEGIN
    INSERT INTO person_audit (type_event, row_id, name, age, gender, address)
    VALUES ('D', OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address);
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_delete_audit
    AFTER DELETE
    ON person
    FOR EACH ROW
EXECUTE FUNCTION fnc_trg_person_delete_audit();

DELETE FROM person WHERE id = 10;

-- ПРОВЕРКА
-- Ожидается 4 строки: I Damir, U Damir, U Bulat, D Damir
SELECT * FROM person_audit ORDER BY created;

-- Ожидается 0: строка удалена из person
SELECT count(*) AS person_10_left FROM person WHERE id = 10;

-- Ожидается 3 триггера: insert, update, delete
SELECT trigger_name, event_manipulation, action_timing
FROM information_schema.triggers
WHERE event_object_table = 'person'
ORDER BY trigger_name;