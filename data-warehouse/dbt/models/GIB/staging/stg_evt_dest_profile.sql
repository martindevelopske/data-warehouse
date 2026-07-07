-- source: GIB.tq_gis.evt_dest_profile  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'destination_name') AS destination_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'notify_oper_on_duty') AS notify_oper_on_duty,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'profile_id') AS profile_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'send_snmp_trap') AS send_snmp_trap,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_dest_profile'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
