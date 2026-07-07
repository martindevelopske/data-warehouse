-- source: GIB.tq_gis.gin_web_premier_dependants  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpd_gpg_code') AS gpd_gpg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dependant_code') AS dependant_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'relation_type') AS relation_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_premier_dependants'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
