-- source: GIB.tq_gis.gin_rebate_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rbt_policy_no') AS rbt_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rbt_amount') AS rbt_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rbt_power_station') AS rbt_power_station,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rebate_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
