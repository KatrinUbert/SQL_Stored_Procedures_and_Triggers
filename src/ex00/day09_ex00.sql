CREATE TABLE person_audit (
created timestamptz NOT NULL default current_timestamp,
type_event char(1) NOT NULL default 'I',
row_id bigint NOT NULL,
name varchar,
age integer,
gender varchar,
address varchar);
	
alter table person_audit add constraint ch_type_event CHECK (type_event IN ('I','U','D'));

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit() RETURNS TRIGGER AS $fnc_trg_person_insert_audit$
BEGIN 
	 IF (TG_OP = 'INSERT') THEN 
	 INSERT INTO person_audit SELECT now(), 'I', NEW.*;
	 END IF;
	 RETURN NULL;
END;
$fnc_trg_person_insert_audit$ LANGUAGE plpgsql;

CREATE TRIGGER trg_person_insert_audit 
AFTER INSERT on person
     FOR EACH ROW EXECUTE PROCEDURE fnc_trg_person_insert_audit();

INSERT INTO person_audit (row_id, name, age, gender, address)
SELECT id, name, age, gender, address FROM person;


INSERT INTO person(id, name, age, gender, address) VALUES (10,'Damir', 22, 'male', 'Irkutsk');
SELECT * FROM person_audit
