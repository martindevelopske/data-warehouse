-- source: CRM.tq_crm.tqc_wealth_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_code') AS wlth_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_tpa_code') AS wlth_tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_fund_source') AS wlth_fund_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_employed') AS wlth_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_self_employed') AS wlth_self_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_marital_status') AS wlth_marital_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_occupation_code') AS wlth_occupation_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_sector_code') AS wlth_sector_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_citizen_cou_code') AS wlth_citizen_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_nationlty_cou_code') AS wlth_nationlty_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_cr')  AS wlth_cr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_cr_year') AS wlth_cr_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_insurance_purpose') AS wlth_insurance_purpose,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_premium_freq') AS wlth_premium_freq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_distribute_channel') AS wlth_distribute_channel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_operating_cou_code') AS wlth_operating_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_parent_cou_code') AS wlth_parent_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_trading_name') AS wlth_trading_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_registered_name') AS wlth_registered_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_cert_reg_no') AS wlth_cert_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_cert_reg_year') AS wlth_cert_reg_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_sou_code') AS wlth_sou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_modified_by') AS wlth_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_modified_date') AS wlth_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_created_date') AS wlth_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_created_by') AS wlth_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_parent_company') AS wlth_parent_company,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_category') AS wlth_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wlth_mode_of_identity') AS wlth_mode_of_identity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wlth_id_number') AS wlth_id_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_wealth_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
