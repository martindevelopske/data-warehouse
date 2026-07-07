-- source: stg_gin_policy_rein_remarks  pk: polr_pol_batch_no
SELECT
  polr_pol_batch_no,
  polr_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polr_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_rein_remarks') }}
ORDER BY polr_pol_batch_no, valid_from
