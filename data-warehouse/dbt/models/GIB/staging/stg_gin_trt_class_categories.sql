-- source: GIB.tq_gis.gin_trt_class_categories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_code')  AS tcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_ta_code') AS tcc_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcc_ta_shr_desc') AS tcc_ta_shr_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_as_code') AS tcc_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_rc_code') AS tcc_rc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcc_rc_sht_desc') AS tcc_rc_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_scl_code') AS tcc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_retention_limit') AS tcc_retention_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcc_retention_type') AS tcc_retention_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_min_eml') AS tcc_min_eml,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcc_fac_oblig_limit') AS tcc_fac_oblig_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trt_class_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
