-- source: GIB.tq_gis.smp_ad_addresses_  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'node')     AS node,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alias')    AS alias,
  JSONExtractString(if(op = 'd', before_data, after_data), 'address')  AS address,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_ad_addresses_'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
