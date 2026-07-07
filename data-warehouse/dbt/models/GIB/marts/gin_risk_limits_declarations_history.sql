-- source: stg_gin_risk_limits_declarations  pk: rltdc_code
SELECT
  rltdc_code,
  rltdc_rskdc_code,
  rltdc_sect_code,
  rltdc_sect_sht_desc,
  rltdc_decl_amount,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rltdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_limits_declarations') }}
ORDER BY rltdc_code, valid_from
