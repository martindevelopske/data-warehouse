-- source: GIB.tq_gis.evt_carrier_configuration  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'area_code') AS area_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone')    AS phone,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pager_type') AS pager_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'protocol')  AS protocol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'connect_delay') AS connect_delay,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'timeout_period') AS timeout_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'country_id') AS country_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_carrier_configuration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
