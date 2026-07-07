-- source: stg_gin_policy_taxes  pk: ptx_trac_scl_code
SELECT
  ptx_trac_scl_code,
  ptx_trac_trnt_code,
  ptx_pol_policy_no,
  ptx_pol_ren_endos_no,
  ptx_pol_batch_no,
  ptx_rate,
  ptx_amount,
  ptx_tl_lvl_code,
  ptx_rate_type,
  ptx_rate_desc,
  ptx_endos_diff_amt,
  ptx_tax_type,
  ptx_risk_pol_level,
  ptx_coin_amount,
  ptx_coin_endos_diff_amt,
  ptx_trans_code,
  ptx_coin_other_client_chrgs,
  ptx_override,
  ptx_override_amt,
  ptx_mandatory,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptx_trac_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_taxes') }}
ORDER BY ptx_trac_scl_code, valid_from
