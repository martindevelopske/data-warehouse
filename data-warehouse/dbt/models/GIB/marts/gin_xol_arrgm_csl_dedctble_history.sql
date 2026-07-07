-- source: stg_gin_xol_arrgm_csl_dedctble  pk: xolcd_code
SELECT
  xolcd_code,
  xolcd_xas_code,
  xolcd_xolor_code,
  xolcd_xolcg_code,
  xolcd_xols_code,
  xolcd_deductible_limit,
  xolcd_max_claim_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xolcd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_xol_arrgm_csl_dedctble') }}
ORDER BY xolcd_code, valid_from
