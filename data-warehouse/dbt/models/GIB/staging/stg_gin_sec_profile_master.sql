-- source: GIB.tq_gis.gin_sec_profile_master  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofm_code') AS sprofm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprofm_scl_code') AS sprofm_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprofm_sec_sht_desc') AS sprofm_sec_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprofm_dt') AS sprofm_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sec_profile_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
