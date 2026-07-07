-- source: stg_gin_ipub_option_extensions_sch  pk: oesipub_code
SELECT
  oesipub_code,
  oesipub_desc,
  oesipub_items,
  oesipub_limit,
  oesipub_risk_type,
  oesipub_done,
  oesipub_scl_code,
  oesipub_prp_code,
  oesipub_pol_batch_no,
  oesipub_oes_code,
  oesipub_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oesipub_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ipub_option_extensions_sch') }}
ORDER BY oesipub_code, valid_from
