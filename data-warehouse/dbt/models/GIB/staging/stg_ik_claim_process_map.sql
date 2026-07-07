-- source: GIB.tq_gis.ik_claim_process_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmp_maintype') AS cmp_maintype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmp_subtype') AS cmp_subtype,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmp_process_no') AS cmp_process_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmp_process_desc') AS cmp_process_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_claim_process_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
