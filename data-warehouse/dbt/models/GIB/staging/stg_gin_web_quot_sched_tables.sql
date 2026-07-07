-- source: GIB.tq_gis.gin_web_quot_sched_tables  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wqt_table_name') AS wqt_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wqt_qr_name') AS wqt_qr_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wqt_qr_code') AS wqt_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wqt_ipu_name') AS wqt_ipu_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_quot_sched_tables'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
