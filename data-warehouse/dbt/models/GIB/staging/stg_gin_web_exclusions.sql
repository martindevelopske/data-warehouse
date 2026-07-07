-- source: GIB.tq_gis.gin_web_exclusions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excl_code') AS excl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excl_narration') AS excl_narration,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excl_scl_code') AS excl_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excl_bind_code') AS excl_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excl_app') AS excl_app,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excl_covt_code') AS excl_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excl_sect_code') AS excl_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excl_sect_sht_desc') AS excl_sect_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_exclusions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
