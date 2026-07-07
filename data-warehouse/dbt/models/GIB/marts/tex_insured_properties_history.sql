-- source: stg_tex_insured_properties  pk: tip_risk_code
SELECT
  tip_risk_code,
  ipu_code,
  agn_license_no,
  body_type,
  bus_type,
  carry_capacity,
  cert_type,
  cert_wef,
  cert_wet,
  chassis_number,
  clnt_email_addrs,
  clnt_pin,
  clnt_tel,
  color,
  covt_sht_desc,
  date_of_birth,
  engine_number,
  full_cert_type,
  ipu_value,
  policy_holder,
  policy_no,
  risk_id,
  tonnage,
  type_of_cert,
  vehicle_make,
  vehicle_model,
  year_of_registration,
  tip_prorata,
  tip_cover_days,
  tip_covt_code,
  tip_covt_sht_desc,
  tip_wef,
  tip_wet,
  tip_pol_policy_no,
  tip_tot_endos_prem_dif,
  tip_property_id,
  tip_sec_scl_code,
  tip_tot_value,
  tip_pol_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tip_risk_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tex_insured_properties') }}
ORDER BY tip_risk_code, valid_from
