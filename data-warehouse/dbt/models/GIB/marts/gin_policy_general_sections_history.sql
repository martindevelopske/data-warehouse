-- source: stg_gin_policy_general_sections  pk: pgs_code
SELECT
  pgs_code,
  pgs_dgs_code,
  pgs_pol_batch_no,
  pgs_pro_code,
  pgs_dhd_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_general_sections') }}
ORDER BY pgs_code, valid_from
