-- source: CRM.tq_crm.tqc_agency_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_code')  AS aac_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_acty_code') AS aac_acty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_wef')  AS aac_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_estimate_wet') AS aac_estimate_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_actual_wet') AS aac_actual_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_remarks') AS aac_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_agn_code') AS aac_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_clnt_code') AS aac_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_spr_code') AS aac_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_sys_code') AS aac_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_mktr_agn_code') AS aac_mktr_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_by_code') AS aac_by_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_by_type') AS aac_by_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_reasons') AS aac_reasons,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
