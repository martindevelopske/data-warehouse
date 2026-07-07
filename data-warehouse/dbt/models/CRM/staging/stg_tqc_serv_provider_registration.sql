-- source: CRM.tq_crm.tqc_serv_provider_registration  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_code') AS spreg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_spr_code') AS spreg_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_year') AS spreg_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_reg_no') AS spreg_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_wef') AS spreg_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_wet') AS spreg_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spreg_accepted') AS spreg_accepted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spreg_grace_prd') AS spreg_grace_prd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_provider_registration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
