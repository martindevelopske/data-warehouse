-- source: stg_api_web_risk_rec  pk: ipuw_code
SELECT
  ipuw_code,
  ipuw_id,
  ipuw_polw_id,
  ipuw_property_id,
  ipuw_desc,
  ipuw_bind_desc,
  ipuw_wef,
  ipuw_wet,
  ipuw_covt_sht_desc,
  ipuw_covt_desc,
  ipuw_value,
  ipuw_scl_code,
  ipuw_scl_desc,
  ipuw_ipu_code,
  ipuw_premium,
  ipuw_clntw_code,
  ipuw_cert_no,
  ipuw_scl_short_desc,
  ipuw_comm_rate,
  ipuw_pwl_code,
  ipuw_ins_ipu_code,
  ipuw_prev_scl_code,
  ipuw_prev_property_id,
  ipuw_add_edit,
  ipuw_polw_code,
  ipuw_commission,
  ipuw_vehicle_make,
  ipuw_vehicle_model,
  ipuw_model_yr,
  ipuw_bind_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipuw_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_api_web_risk_rec') }}
ORDER BY ipuw_code, valid_from
