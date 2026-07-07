-- source: stg_tqc_web_clnt_lifestyles  pk: wlst_code
SELECT
  wlst_code,
  wlst_wclnt_code,
  wlst_height,
  wlst_weight,
  wlst_hazardous,
  wslt_wtquo_code,
  wlst_wclnt_type,
  wlst_height_unit,
  wlst_weight_unit,
  wlst_bmi,
  wlst_period_alcohol,
  wlst_alcohol_frequency,
  wlst_alcohol_quantity,
  wlst_consume_alcohol,
  wlst_period_tobacco,
  wlst_tobacco_frequency,
  wlst_tobacco_quantity,
  wlst_consume_tobacco,
  wlst_travelled,
  wlst_hazard_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wlst_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_web_clnt_lifestyles') }}
ORDER BY wlst_code, valid_from
