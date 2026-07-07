-- source: stg_gin_quick_quot_taxes  pk: qqtt_code
SELECT
  qqtt_code,
  qqtt_qqtn_code,
  qqtt_trac_trnt_code,
  qqtt_rate,
  qqtt_tax_amt,
  qqtt_rate_type,
  qqtt_rate_desc,
  qqtt_trnt_renewal_endos,
  qqtt_taxr_code,
  qqtt_tl_lvl_code,
  qqtt_tax_type,
  qqtt_risk_prod_level,
  qqtt_taxr_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qqtt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quick_quot_taxes') }}
ORDER BY qqtt_code, valid_from
