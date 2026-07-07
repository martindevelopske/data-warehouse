-- source: GIB.tq_gis.gin_web_agency_sections  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wact_agn_code') AS wact_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wact_scvts_code') AS wact_scvts_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_agency_sections'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
