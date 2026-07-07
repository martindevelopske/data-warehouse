-- source: GIB.tq_gis.gin_web_marine_ports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_code') AS port_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_cou_sht_desc') AS port_cou_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_name') AS port_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'port_cou_code') AS port_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_type') AS port_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_sht_desc') AS port_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'port_country') AS port_country,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_marine_ports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
