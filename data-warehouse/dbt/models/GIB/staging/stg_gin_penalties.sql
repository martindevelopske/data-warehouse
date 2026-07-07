-- source: GIB.tq_gis.gin_penalties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pnt_code')  AS pnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_sht_desc') AS pnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_desc') AS pnt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_wef')  AS pnt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_wet')  AS pnt_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_appl_lvl') AS pnt_appl_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pnt_per_code') AS pnt_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pnt_rate_desc') AS pnt_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pnt_rate')  AS pnt_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_penalties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
