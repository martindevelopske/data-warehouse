-- source: stg_gin_crop_yield_ins_sch  pk: cyi_code
SELECT
  cyi_code,
  cyi_ipu_code,
  cyi_county,
  cyi_ins_unit_area,
  cyi_crop,
  cyi_yeld_measr_unt,
  cyi_lngtrm_expctd_yld,
  cyi_expctd_yield_data_src,
  cyi_cvrge_pct,
  cyi_ins_yield_per_acre,
  cyi_ins_area,
  cyi_val_per_unt_yld,
  cyi_si,
  cyi_ins_start_dt,
  cyi_ins_period_days,
  cyi_ins_expr_dt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cyi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_crop_yield_ins_sch') }}
ORDER BY cyi_code, valid_from
