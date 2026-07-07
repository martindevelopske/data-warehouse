-- source: GIB.tq_gis.smp_ad_parms_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'background_discovery') AS background_discovery,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'background_frequency') AS background_frequency,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_ad_parms_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
