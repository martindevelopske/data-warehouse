-- source: GIB.tq_gis.gin_aki_sea_country_port  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ascp_code') AS ascp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ascp_name') AS ascp_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aki_sea_country_port'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
