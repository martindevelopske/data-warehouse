-- source: CRM.tq_crm.tqc_service_provider_reg  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_code') AS sreg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_spr_code') AS sreg_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sreg_year') AS sreg_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_licence_no') AS sreg_licence_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_wef') AS sreg_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_wet') AS sreg_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sreg_accepted') AS sreg_accepted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_provider_reg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
