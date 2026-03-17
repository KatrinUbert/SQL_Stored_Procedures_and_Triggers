DROP FUNCTION fnc_persons_male();
DROP FUNCTION fnc_persons_female();

CREATE FUNCTION fnc_persons(IN pgender varchar DEFAULT 'female') RETURNS SETOF varchar AS $$
SELECT name
FROM person
WHERE gender = pgender
$$ LANGUAGE SQL;
SELECT * FROM fnc_persons(pgender := 'male');
SELECT * FROM fnc_persons();