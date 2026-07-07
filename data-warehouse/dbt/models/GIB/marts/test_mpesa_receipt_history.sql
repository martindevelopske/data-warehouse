-- source: stg_test_mpesa_receipt  pk: ref_date
SELECT
  ref_date,
  ref_no,
  narration,
  amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ref_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_test_mpesa_receipt') }}
ORDER BY ref_date, valid_from
