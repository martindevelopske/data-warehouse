-- source: GIB.tq_gis.smp_ad_nodes_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'node')     AS node,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remote_name') AS remote_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'selected_for_discovery') AS selected_for_discovery,
  JSONExtractString(if(op = 'd', before_data, after_data), 'discover_state') AS discover_state,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'discover_flags') AS discover_flags,
  JSONExtractString(if(op = 'd', before_data, after_data), 'discover_time') AS discover_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_contact_attempt') AS last_contact_attempt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sequence')  AS sequence,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_ad_nodes_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
