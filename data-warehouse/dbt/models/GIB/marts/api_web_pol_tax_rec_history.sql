-- source: stg_api_web_pol_tax_rec  pk: poltx_code
SELECT
  poltx_code,
  poltx_polw_id,
  poltx_trac_trnt_code,
  poltx_pol_policy_no,
  poltx_rate,
  poltx_endos_diff_amt,
  poltx_tl_lvl_code,
  poltx_rate_type,
  poltx_rate_desc,
  poltx_risk_pol_level,
  poltx_polw_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poltx_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_pol_tax_rec') }}
ORDER BY poltx_code, valid_from
