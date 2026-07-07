-- source: stg_mpesa_reconsiliation  pk: mode_type
SELECT
  mode_type,
  mpesa_date,
  ref_no,
  narration,
  amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mode_type ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_mpesa_reconsiliation') }}
ORDER BY mode_type, valid_from
