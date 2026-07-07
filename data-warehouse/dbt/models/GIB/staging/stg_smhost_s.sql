-- source: GIB.tq_gis.smhost_s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_sequenceid_') AS namedobject_id_sequenceid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'namedobject_id_objecttype_') AS namedobject_id_objecttype_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host_hostname_') AS host_hostname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host_rpcaddress_') AS host_rpcaddress_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host_ftpaddress_') AS host_ftpaddress_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host_os_') AS host_os_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'host_osversion_') AS host_osversion_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'host_state_') AS host_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'host_issoserver_') AS host_issoserver_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'host_isdistributionhost_') AS host_isdistributionhost_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smhost_s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
