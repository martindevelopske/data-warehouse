-- source: GIB.tq_gis.gin_events  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eve_code')  AS eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_sht_desc') AS eve_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_date') AS eve_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_desc') AS eve_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_location') AS eve_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_cause') AS eve_cause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_type') AS eve_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_wef')  AS eve_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eve_wet')  AS eve_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eve_xas_code') AS eve_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eve_relr_code') AS eve_relr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_events'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
