-- source: stg_gin_debits_to_move  pk: pol_drcr_no
SELECT
  pol_drcr_no,
  date_to_move_to,
  original_date,
  moved,
  remarks,
  processng_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pol_drcr_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_debits_to_move') }}
ORDER BY pol_drcr_no, valid_from
