-- source: GIB.tq_gis.gin_notification_reports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_rpt_code') AS not_rpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rpt_name') AS not_rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rpt_desc') AS not_rpt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rpt_doc_type') AS not_rpt_doc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notification_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
