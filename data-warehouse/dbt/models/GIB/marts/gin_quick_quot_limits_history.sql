-- source: stg_gin_quick_quot_limits  pk: qqtl_code
SELECT
  qqtl_code,
  qqtl_qqtn_code,
  qqtl_sect_code,
  qqtl_sect_sht_desc,
  qqtl_limit_amt,
  qqtl_prem_rate,
  qqtl_prem_amt,
  qqtl_sect_type,
  qqtl_min_premium,
  qqtl_rate_type,
  qqtl_rate_desc,
  qqtl_rate_div_factor,
  qqtl_multiplier_rate,
  qqtl_multiplier_div_factor,
  qqtl_free_limit,
  qqtl_compute,
  qqtl_si_limit_type,
  qqtl_si_rate,
  qqtl_annual_prem,
  qqtl_qqtn_no,
  qqtl_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qqtl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quick_quot_limits') }}
ORDER BY qqtl_code, valid_from
