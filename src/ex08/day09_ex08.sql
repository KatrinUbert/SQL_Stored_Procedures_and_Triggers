CREATE OR REPLACE FUNCTION fnc_fibonacci (IN pstop numeric DEFAULT 10) RETURNS SETOF numeric AS $$
WITH RECURSIVE fib(a,b) AS
(SELECT 0::numeric, 1::numeric  UNION ALL SELECT b, a + b FROM fib WHERE b <= pstop
)
SELECT a FROM fib 
$$ LANGUAGE SQL;

select * from fnc_fibonacci(100);
select * from fnc_fibonacci();