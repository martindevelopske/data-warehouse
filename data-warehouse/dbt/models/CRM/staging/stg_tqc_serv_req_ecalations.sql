-- source: CRM.tq_crm.tqc_serv_req_ecalations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_code')  AS sre_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_srt_code') AS sre_srt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_duration') AS sre_lvl_duration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_one_assignee') AS sre_lvl_one_assignee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_two_duration') AS sre_lvl_two_duration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sre_lvl_two_assignee') AS sre_lvl_two_assignee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_req_ecalations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
