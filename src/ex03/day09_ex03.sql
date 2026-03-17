DROP TRIGGER trg_person_insert_audit  ON person CASCADE;
DROP TRIGGER trg_person_update_audit  ON person CASCADE;
DROP TRIGGER trg_person_delete_audit  ON person CASCADE;
DROP FUNCTION fnc_trg_person_insert_audit;
DROP FUNCTION fnc_trg_person_update_audit;
DROP FUNCTION fnc_trg_person_delete_audit;
DELETE FROM person_audit WHERE type_event IN ('I','U','D');


CREATE OR REPLACE FUNCTION fnc_trg_person_audit() RETURNS TRIGGER AS $fnc_trg_person_audit$
BEGIN 
	 IF (TG_OP = 'DELETE') THEN 
	 INSERT INTO person_audit SELECT now(), 'D', OLD.*;
	 ELSIF (TG_OP = 'INSERT') THEN 
	 INSERT INTO person_audit SELECT now(), 'I', NEW.*;
	 ELSIF (TG_OP = 'UPDATE') THEN
	 INSERT INTO person_audit SELECT now(), 'U', NEW.*;
	 END IF;
	 RETURN NULL;
END;
$fnc_trg_person_audit$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_audit 
AFTER INSERT OR UPDATE OR DELETE on person
     FOR EACH ROW EXECUTE PROCEDURE fnc_trg_person_audit();


INSERT INTO person(id, name, age, gender, address)  VALUES (10,'Damir', 22, 'male', 'Irkutsk'); UPDATE person SET name = 'Bulat' WHERE id = 10; UPDATE person SET name = 'Damir' WHERE id = 10; DELETE FROM person WHERE id = 10;
SELECT * FROM person_audit;






