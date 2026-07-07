-- source: CRM.tq_crm.hte_tqc_countries  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_admin_reg_mandatory') AS cou_admin_reg_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_drug_status') AS cou_drug_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_high_risk') AS cou_high_risk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_schegen') AS cou_schegen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_un_sanctioned') AS cou_un_sanctioned,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_base_curr') AS cou_base_curr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_client_number') AS cou_client_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_code')  AS cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_created_date') AS cou_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_curr_serial') AS cou_curr_serial,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_drug_wef_date') AS cou_drug_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_drug_wet_date') AS cou_drug_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_high_risk_wef_date') AS cou_high_risk_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_high_risk_wet_date') AS cou_high_risk_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_mobile_prefix') AS cou_mobile_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_modified_date') AS cou_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_tel_max_len') AS cou_tel_max_len,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_tel_min_len') AS cou_tel_min_len,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_un_sanctioned_wef_date') AS cou_un_sanctioned_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_un_sanctioned_wet_date') AS cou_un_sanctioned_wet_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cou_zip_code') AS cou_zip_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_admin_reg_type') AS cou_admin_reg_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_emb_code') AS cou_emb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_created_by') AS cou_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_modified_by') AS cou_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_name') AS cou_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_nationality') AS cou_nationality,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_sht_desc') AS cou_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cou_sub_admin_reg_type') AS cou_sub_admin_reg_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_countries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
