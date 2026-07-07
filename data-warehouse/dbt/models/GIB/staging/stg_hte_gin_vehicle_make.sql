-- source: GIB.tq_gis.hte_gin_vehicle_make  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmk_code')  AS vmk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmk_org_code') AS vmk_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmk_make_indstr_code') AS vmk_make_indstr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmk_name') AS vmk_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_vehicle_make'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
