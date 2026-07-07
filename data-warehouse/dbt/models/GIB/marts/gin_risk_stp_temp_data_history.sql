-- source: stg_gin_risk_stp_temp_data  pk: stpr_stp_code
SELECT
  stpr_stp_code,
  stpr_property_id,
  stpr_desc,
  stpr_scl_code,
  stpr_scl_desc,
  stpr_cvt_code,
  stpr_cvt_desc,
  stpr_bind_code,
  stpr_bind_desc,
  stpr_sect_code,
  stpr_sect_desc,
  stpr_limit,
  stpr_sct_but_charge,
  stpr_rsk_but_charge,
  stpr_make,
  stpr_model,
  stpr_yom,
  stpr_cc,
  stpr_engineno,
  stpr_chasisno,
  stpr_wef,
  stpr_wet,
  stpr_rsk_si,
  stpr_passport_no,
  stpr_from_location,
  stpr_action_type,
  stpr_gis_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY stpr_stp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_stp_temp_data') }}
ORDER BY stpr_stp_code, valid_from
