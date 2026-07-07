-- source: CRM.tq_crm.tqc_serv_req_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srt_code')  AS srt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srt_sht_desc') AS srt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srt_desc') AS srt_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_req_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
