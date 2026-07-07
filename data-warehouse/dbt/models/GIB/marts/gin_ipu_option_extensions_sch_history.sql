-- source: stg_gin_ipu_option_extensions_sch  pk: oesipu_code
SELECT
  oesipu_code,
  oesipu_desc,
  oesipu_items,
  oesipu_limit,
  oesipu_risk_type,
  oesipu_ipu_code,
  oesipu_done,
  oesipu_scl_code,
  oesipu_prp_code,
  oesipu_pol_batch_no,
  oesipu_oes_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oesipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ipu_option_extensions_sch') }}
ORDER BY oesipu_code, valid_from
