-- source: GIB.tq_gis.load_client_rejected  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'account')  AS account,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reg_no')   AS reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insured')  AS insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_client_rejected'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
