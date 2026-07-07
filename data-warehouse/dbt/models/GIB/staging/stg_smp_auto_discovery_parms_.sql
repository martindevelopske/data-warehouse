-- source: GIB.tq_gis.smp_auto_discovery_parms_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_frequency') AS ad_frequency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_conn_timeout') AS ad_conn_timeout,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_update_frequency') AS ad_update_frequency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_update_count') AS ad_update_count,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_enable') AS ad_enable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_auto_discovery_parms_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
