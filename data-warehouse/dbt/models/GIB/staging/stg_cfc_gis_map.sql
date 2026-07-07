-- source: GIB.tq_gis.cfc_gis_map  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'client_code') AS client_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_ready') AS load_ready,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_success') AS load_success,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polno_new') AS polno_new,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_gis_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
