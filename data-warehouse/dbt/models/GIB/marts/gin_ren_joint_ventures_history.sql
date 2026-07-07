-- source: stg_gin_ren_joint_ventures  pk: jve_code
SELECT
  jve_code,
  jve_pol_batch_no,
  jve_prp_code,
  jve_percantage,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY jve_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_joint_ventures') }}
ORDER BY jve_code, valid_from
