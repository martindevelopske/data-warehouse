-- source: GIB.tq_gis.hte_gin_service_req_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'req_code')  AS req_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'req_organization_code') AS req_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'req_version') AS req_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'req_description') AS req_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'req_name') AS req_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'req_platform') AS req_platform,
  JSONExtractString(if(op = 'd', before_data, after_data), 'req_priority') AS req_priority,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_service_req_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
