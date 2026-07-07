-- source: GIB.tq_gis.pa_load_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_ready') AS load_ready,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_success') AS load_success,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_load_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
