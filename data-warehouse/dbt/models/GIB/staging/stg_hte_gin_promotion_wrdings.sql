-- source: GIB.tq_gis.hte_gin_promotion_wrdings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmd_code') AS prmd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmd_organization_code') AS prmd_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmd_pro_code') AS prmd_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prmd_wef') AS prmd_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prmd_wet') AS prmd_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prmd_narration') AS prmd_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_promotion_wrdings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
