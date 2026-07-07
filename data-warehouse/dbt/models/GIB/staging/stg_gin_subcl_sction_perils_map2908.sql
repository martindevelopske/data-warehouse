-- source: GIB.tq_gis.gin_subcl_sction_perils_map2908  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_code') AS ssprm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_scl_code') AS ssprm_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_sect_code') AS ssprm_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssprm_sect_sht_desc') AS ssprm_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_per_code') AS ssprm_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssprm_per_sht_desc') AS ssprm_per_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_sec_code') AS ssprm_sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssprm_bind_type') AS ssprm_bind_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_bind_code') AS ssprm_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_sspr_code') AS ssprm_sspr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ssprm_per_type') AS ssprm_per_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_ssprm_code') AS ssprm_ssprm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssprm_ssp_code') AS ssprm_ssp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_sction_perils_map2908'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
