-- source: stg_gin_claim_profile_master  pk: cprofm_code
SELECT
  cprofm_code,
  cprofm_scl_code,
  cprofm_prd_from,
  cprofm_prd_to,
  cprofm_cla_code,
  cprofm_gross_net,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cprofm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claim_profile_master') }}
ORDER BY cprofm_code, valid_from
