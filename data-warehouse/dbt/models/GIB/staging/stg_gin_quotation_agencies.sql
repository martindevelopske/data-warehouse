-- source: GIB.tq_gis.gin_quotation_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qua_code')  AS qua_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qua_quot_code') AS qua_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qua_agn_code') AS qua_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qua_agn_asgn') AS qua_agn_asgn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qua_authorized') AS qua_authorized,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
