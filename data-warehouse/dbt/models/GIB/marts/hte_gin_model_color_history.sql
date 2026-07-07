-- source: stg_hte_gin_model_color  pk: rn_
SELECT
  rn_,
  modc_code,
  modc_vmod_code,
  modc_version,
  modc_desc,
  modc_main_color,
  modc_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_model_color') }}
ORDER BY rn_, valid_from
