-- source: GIB.tq_gis.gin_prem_cover_periods  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_code')  AS pcp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_cover_from') AS pcp_cover_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_cover_to') AS pcp_cover_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_scl_code_code') AS pcp_scl_code_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_sec_sect_code_code') AS pcp_sec_sect_code_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pcp_bind_code_code') AS pcp_bind_code_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prem_cover_periods'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
