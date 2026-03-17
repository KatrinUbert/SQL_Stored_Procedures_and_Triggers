CREATE FUNCTION fnc_persons_female() RETURNS SETOF varchar AS $$
SELECT name FROM person WHERE gender = 'female'$$ LANGUAGE SQL;

CREATE FUNCTION fnc_persons_male() RETURNS SETOF varchar AS $$
SELECT name FROM person WHERE gender = 'male'$$ LANGUAGE SQL;

SELECT * FROM fnc_persons_female();
SELECT * FROM fnc_persons_male();
