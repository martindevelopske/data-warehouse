-- source: stg_temp_marine_sections  pk: tms_prr_code
SELECT
  tms_prr_code,
  sect_code,
  scl_code,
  bind_code,
  class,
  binder,
  secton,
  rate,
  rate_desc,
  div_factor,
  rate_type,
  eff_from,
  eff_to,
  range_from,
  range_to,
  min_prem,
  prorata,
  deleted,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tms_prr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_marine_sections') }}
ORDER BY tms_prr_code, valid_from
