-- source: GIB.tq_gis.gin_subclass_clm_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcs_code') AS sclcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcs_ucls_code') AS sclcs_ucls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcs_scl_code') AS sclcs_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcs_wef') AS sclcs_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcs_wet') AS sclcs_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sclcs_sspr_code') AS sclcs_sspr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclcs_mandtry') AS sclcs_mandtry,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subclass_clm_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
