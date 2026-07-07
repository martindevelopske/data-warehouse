-- source: GIB.tq_gis.hte_gin_vessel_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vst_code')  AS vst_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vst_organization_code') AS vst_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vst_version') AS vst_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vst_name') AS vst_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_vessel_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
