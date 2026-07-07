-- source: stg_gin_policy_end_remarks  pk: polrmk_code
SELECT
  polrmk_code,
  polrmk_pol_batch_no,
  polrmk_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polrmk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_end_remarks') }}
ORDER BY polrmk_code, valid_from
