-- source: GIB.tq_gis.gin_clt  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_ta_code') AS clt_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_ta_sht_desc') AS clt_ta_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_scl_code') AS clt_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_wef')  AS clt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clt_wet')  AS clt_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_code')  AS clt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_as_code') AS clt_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_retention_limit') AS clt_retention_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_min_eml') AS clt_min_eml,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_new_scl') AS clt_new_scl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
