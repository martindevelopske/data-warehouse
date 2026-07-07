-- source: stg_gin_quotation_slip_agn_prods  pk: qsap_code
SELECT
  qsap_code,
  qsap_qsa_code,
  qsap_qsp_code,
  qsap_agn_code,
  qsap_limit_amt,
  qsap_prem_rate,
  qsap_prem_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qsap_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quotation_slip_agn_prods') }}
ORDER BY qsap_code, valid_from
