-- source: GIB.tq_gis.gin_claim_priority_levels  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpl_code')  AS cpl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpl_sht_desc') AS cpl_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpl_level') AS cpl_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_priority_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
