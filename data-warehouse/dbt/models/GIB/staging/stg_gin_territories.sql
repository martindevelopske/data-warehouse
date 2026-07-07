-- source: GIB.tq_gis.gin_territories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'terr_code') AS terr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terr_description') AS terr_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terr_details') AS terr_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'terr_organization_code') AS terr_organization_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_territories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
