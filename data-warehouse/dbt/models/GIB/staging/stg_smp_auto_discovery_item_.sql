-- source: GIB.tq_gis.smp_auto_discovery_item_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte1') AS ipaddr_byte1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte2') AS ipaddr_byte2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte3') AS ipaddr_byte3,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte4') AS ipaddr_byte4,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte4_upperlimit') AS ipaddr_byte4_upperlimit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipaddr_byte4_lastused') AS ipaddr_byte4_lastused,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_auto_discovery_item_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
