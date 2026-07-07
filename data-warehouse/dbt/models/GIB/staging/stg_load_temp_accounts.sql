-- source: GIB.tq_gis.load_temp_accounts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_no') AS client_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_no')   AS old_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_no')   AS acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_temp_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
