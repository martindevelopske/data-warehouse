-- source: stg_gin_ri_pool_subcl_perils  pk: rpscp_code
SELECT
  rpscp_code,
  rpscp_scl_code,
  rpscp_sspr_code,
  rpscp_per_code,
  rpscp_pta_code,
  rpscp_claims_rate,
  rpscp_covt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpscp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ri_pool_subcl_perils') }}
ORDER BY rpscp_code, valid_from
