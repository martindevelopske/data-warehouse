-- source: GIB.tq_gis.gin_bndr_decl_excl_temp_sects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdets_code') AS bdets_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdets_bind_code') AS bdets_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdets_covt_code') AS bdets_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdets_sect_code') AS bdets_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdets_excl_tmp_col') AS bdets_excl_tmp_col,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdets_scl_code') AS bdets_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdets_zero_limit_allowed') AS bdets_zero_limit_allowed,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bndr_decl_excl_temp_sects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
