-- source: GIB.tq_gis.gin_section_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_per_code') AS sp_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_per_sht_desc') AS sp_per_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_sec_sect_code') AS sp_sec_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_sect_sht_desc') AS sp_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_sec_scl_code') AS sp_sec_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_group_code') AS sp_group_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_mandatory') AS sp_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_peril_limit') AS sp_peril_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_peril_type') AS sp_peril_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_si_or_limit') AS sp_si_or_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sp_covt_code') AS sp_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sp_covt_sht_desc') AS sp_covt_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_section_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
