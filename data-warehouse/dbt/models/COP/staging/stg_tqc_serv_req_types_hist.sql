-- source: COP.tq_crm.tqc_serv_req_types_hist  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srt_code')) AS srt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'srt_sht_desc')) AS srt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'srt_desc')) AS srt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRT_REASON_FOR_CHANGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRT_REASON_FOR_CHANGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srt_reason_for_change')) AS srt_reason_for_change,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_req_types_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
