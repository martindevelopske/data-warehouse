-- source: GIB.tq_gis.cfcpol_map_heripol  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'heripol')  AS heripol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'heriagt')  AS heriagt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagt')   AS cfcagt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfccom')    AS cfccom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcfreq')  AS cfcfreq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcmode')  AS cfcmode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcinst')  AS cfcinst,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcinstac') AS cfcinstac,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cfcpol')    AS cfcpol,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfcpol_map_heripol'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
