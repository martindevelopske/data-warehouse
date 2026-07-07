-- source: stg_hte_tqc_countries  pk: rn_
SELECT
  rn_,
  cou_admin_reg_mandatory,
  cou_drug_status,
  cou_high_risk,
  cou_schegen,
  cou_un_sanctioned,
  cou_base_curr,
  cou_client_number,
  cou_code,
  cou_created_date,
  cou_curr_serial,
  cou_drug_wef_date,
  cou_drug_wet_date,
  cou_high_risk_wef_date,
  cou_high_risk_wet_date,
  cou_mobile_prefix,
  cou_modified_date,
  cou_tel_max_len,
  cou_tel_min_len,
  cou_un_sanctioned_wef_date,
  cou_un_sanctioned_wet_date,
  cou_zip_code,
  cou_admin_reg_type,
  cou_emb_code,
  cou_created_by,
  cou_modified_by,
  cou_name,
  cou_nationality,
  cou_sht_desc,
  cou_sub_admin_reg_type,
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
FROM {{ ref('stg_hte_tqc_countries') }}
ORDER BY rn_, valid_from
