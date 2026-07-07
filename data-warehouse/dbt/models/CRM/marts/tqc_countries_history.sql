-- source: stg_tqc_countries  pk: cou_code
SELECT
  cou_code,
  cou_sht_desc,
  cou_name,
  cou_base_curr,
  cou_nationality,
  cou_zip_code,
  cou_schegen,
  cou_admin_reg_type,
  cou_admin_reg_mandatory,
  cou_emb_code,
  cou_curr_serial,
  cou_mobile_prefix,
  cou_client_number,
  cou_tel_max_len,
  cou_tel_min_len,
  cou_created_by,
  cou_created_date,
  cou_modified_by,
  cou_modified_date,
  cou_drug_status,
  cou_drug_wef_date,
  cou_drug_wet_date,
  cou_high_risk_wef_date,
  cou_high_risk_wet_date,
  cou_high_risk,
  cou_sub_admin_reg_type,
  cou_un_sanctioned_wef_date,
  cou_un_sanctioned_wet_date,
  cou_un_sanctioned,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cou_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_countries') }}
ORDER BY cou_code, valid_from
