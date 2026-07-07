-- source: CRM.tq_crm.tqc_agency_registration  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_code') AS areg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_agn_code') AS areg_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_year') AS areg_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'areg_reg_no') AS areg_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'areg_wef') AS areg_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'areg_wet') AS areg_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'areg_accepted') AS areg_accepted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'areg_grace_prd') AS areg_grace_prd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_registration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
