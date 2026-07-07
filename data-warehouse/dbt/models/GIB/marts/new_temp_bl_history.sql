-- source: stg_new_temp_bl  pk: rno
SELECT
  rno,
  cowner,
  renewal_date,
  policy_type,
  reg_no,
  cover,
  sum_insured,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_new_temp_bl') }}
ORDER BY rno, valid_from
