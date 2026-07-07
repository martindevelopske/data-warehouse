-- source: GIB.tq_gis.gin_ext_data_medias  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edm_code')  AS edm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edm_item_code') AS edm_item_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edm_qty')   AS edm_qty,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edm_media_type') AS edm_media_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edm_data_type') AS edm_data_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edm_bakup_source') AS edm_bakup_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'edm_bakup_loc') AS edm_bakup_loc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edm_bakup_cost') AS edm_bakup_cost,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'edm_edp_code') AS edm_edp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ext_data_medias'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
