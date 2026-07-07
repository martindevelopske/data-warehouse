-- source: GIB.tq_gis.gin_statement_print  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_username') AS gsp_username,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsp_client_code') AS gsp_client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsp_client_name') AS gsp_client_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_statement_print'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
