-- source: stg_gin_risks_declarations  pk: rskdc_code
SELECT
  rskdc_code,
  rskdc_poldc_code,
  rskdc_ipu_id,
  rskdc_ipu_property_id,
  rskdc_decl_amount,
  rskdc_decl_no,
  rskdc_decl_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rskdc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risks_declarations') }}
ORDER BY rskdc_code, valid_from
