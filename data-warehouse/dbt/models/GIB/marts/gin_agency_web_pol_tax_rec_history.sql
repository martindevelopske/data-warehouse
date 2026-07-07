-- source: stg_gin_agency_web_pol_tax_rec  pk: awtx_code
SELECT
  awtx_code,
  awtx_polw_id,
  awtx_trac_trnt_code,
  awtx_pol_policy_no,
  awtx_rate,
  awtx_endos_diff_amt,
  awtx_tl_lvl_code,
  awtx_rate_type,
  awtx_rate_desc,
  awtx_risk_pol_level,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY awtx_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agency_web_pol_tax_rec') }}
ORDER BY awtx_code, valid_from
