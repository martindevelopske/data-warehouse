-- source: GIB.tq_gis.gin_product_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prg_code')  AS prg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_descn') AS prg_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_type') AS prg_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_sht_desc') AS prg_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_stamp') AS prg_stamp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prg_organization_code') AS prg_organization_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prg_image') AS prg_image,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_product_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
