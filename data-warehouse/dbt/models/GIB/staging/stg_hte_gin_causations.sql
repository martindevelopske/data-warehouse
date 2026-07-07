-- source: GIB.tq_gis.hte_gin_causations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cas_code')  AS cas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cas_organization_code') AS cas_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cas_version') AS cas_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cas_desc') AS cas_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cas_sht_desc') AS cas_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_causations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
