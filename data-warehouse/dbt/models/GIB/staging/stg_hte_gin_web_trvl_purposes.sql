-- source: GIB.tq_gis.hte_gin_web_trvl_purposes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtp_code')  AS wtp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtp_display') AS wtp_display,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtp_purpose') AS wtp_purpose,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_web_trvl_purposes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
