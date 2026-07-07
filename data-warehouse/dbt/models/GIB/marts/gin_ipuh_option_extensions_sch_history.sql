-- source: stg_gin_ipuh_option_extensions_sch  pk: oesipuh_code
SELECT
  oesipuh_code,
  oesipuh_desc,
  oesipuh_items,
  oesipuh_limit,
  oesipuh_risk_type,
  oesipuh_done,
  oesipuh_scl_code,
  oesipuh_prp_code,
  oesipuh_pol_batch_no,
  oesipuh_oes_code,
  oesipuh_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oesipuh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ipuh_option_extensions_sch') }}
ORDER BY oesipuh_code, valid_from
