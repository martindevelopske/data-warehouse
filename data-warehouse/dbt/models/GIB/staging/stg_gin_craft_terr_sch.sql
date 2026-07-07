-- source: GIB.tq_gis.gin_craft_terr_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crftter_code') AS crftter_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crftter_ipu_code') AS crftter_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crftter_desc') AS crftter_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_craft_terr_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
