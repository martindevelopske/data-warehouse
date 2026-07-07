-- source: GIB.tq_gis.cfc_agt_not_term  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agentno')   AS agentno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentname') AS agentname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'newno')     AS newno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_date') AS status_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adv_by')   AS adv_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_agt_not_term'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
