-- source: stg_gin_quot_risk_taxes  pk: qrt_code
SELECT
  qrt_code,
  qrt_qpt_code,
  qrt_qr_code,
  qrt_quot_code,
  qrt_trac_trnt_code,
  qrt_rate,
  qrt_tax_amt,
  qrt_rate_type,
  qrt_rate_desc,
  qrt_taxr_code,
  qrt_tl_lvl_code,
  qrt_tax_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risk_taxes') }}
ORDER BY qrt_code, valid_from
