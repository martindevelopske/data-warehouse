-- source: GIB.tq_gis.gin_subcl_sect_premfactors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspf_prf_code') AS sspf_prf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspf_sec_sect_code') AS sspf_sec_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspf_sec_scl_code') AS sspf_sec_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspf_wef') AS sspf_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sspf_wet') AS sspf_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sspf_code') AS sspf_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_sect_premfactors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
