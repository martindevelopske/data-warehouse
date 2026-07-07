-- source: stg_gin_model_color  pk: modc_code
SELECT
  modc_code,
  modc_sht_desc,
  modc_desc,
  modc_vmod_code,
  modc_main_color,
  modc_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY modc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_model_color') }}
ORDER BY modc_code, valid_from
