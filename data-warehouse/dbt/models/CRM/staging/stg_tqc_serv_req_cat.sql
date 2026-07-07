-- source: CRM.tq_crm.tqc_serv_req_cat  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_code') AS tsrc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrc_name') AS tsrc_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_validity') AS tsrc_validity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_usr_code') AS tsrc_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_brn_code') AS tsrc_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_srt_code') AS tsrc_srt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsrc_default') AS tsrc_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_req_cat'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
