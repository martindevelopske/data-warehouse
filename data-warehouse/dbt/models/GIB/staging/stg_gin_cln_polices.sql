-- source: GIB.tq_gis.gin_cln_polices  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_drc_no') AS policy_drc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'narration') AS narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cln_polices'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
