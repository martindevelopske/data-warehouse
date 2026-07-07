-- source: GIB.tq_gis.countries_iso  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'iso_code') AS iso_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country_name') AS country_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'countries_iso'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
