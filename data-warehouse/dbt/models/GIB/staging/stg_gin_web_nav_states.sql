-- source: GIB.tq_gis.gin_web_nav_states  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nav_state_code') AS nav_state_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_code') AS quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_url') AS state_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'visit_timestamp') AS visit_timestamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'navigation_data') AS navigation_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_web_nav_states'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
