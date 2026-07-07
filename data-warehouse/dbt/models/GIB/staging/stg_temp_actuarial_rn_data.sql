-- source: GIB.tq_gis.temp_actuarial_rn_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_no') AS policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'production_2023') AS production_2023,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'production_2024') AS production_2024,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_of_business') AS type_of_business,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'policy_count') AS policy_count,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_actuarial_rn_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
