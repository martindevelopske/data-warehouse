-- source: stg_gin_web_quot_product_taxes  pk: qpt_code
SELECT
  qpt_code,
  qpt_qp_code,
  qpt_quot_code,
  qpt_trac_trnt_code,
  qpt_rate,
  qpt_tax_amt,
  qpt_rate_type,
  qpt_rate_desc,
  qpt_trnt_renewal_endos,
  qpt_taxr_code,
  qpt_tl_lvl_code,
  qpt_tax_type,
  qpt_risk_prod_level,
  qpt_taxr_scl_code,
  qpt_qr_code,
  qpt_optional,
  qpt_apply_cl,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_quot_product_taxes') }}
ORDER BY qpt_code, valid_from
