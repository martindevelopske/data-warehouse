-- source: stg_temp_mpesa  pk: mpsmode
SELECT
  mpsmode,
  mps_date,
  ref_no,
  narration,
  amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpsmode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_mpesa') }}
ORDER BY mpsmode, valid_from
