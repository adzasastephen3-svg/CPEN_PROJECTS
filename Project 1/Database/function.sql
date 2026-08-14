CREATE OR REPLACE FUNCTION calculate_outstanding_fees()
RETURNS JSON
LANGUAGE plpgsql
AS
$$
DECLARE
    result JSON;
BEGIN

SELECT json_agg(

json_build_object(

'student_id', s.student_id,
'index_number', s.index_number,
'student_name', s.first_name || ' ' || s.last_name,
'total_fee', f.total_fee,
'amount_paid', COALESCE(SUM(p.amount_paid),0),
'outstanding_fee',
f.total_fee - COALESCE(SUM(p.amount_paid),0)

)

)

INTO result

FROM students s

JOIN fees f
ON f.fee_id = 1

LEFT JOIN student_fee_payments p
ON s.student_id = p.student_id
AND p.fee_id = f.fee_id

GROUP BY
s.student_id,
s.index_number,
s.first_name,
s.last_name,
f.total_fee

ORDER BY s.student_id;

RETURN result;

END;
$$;