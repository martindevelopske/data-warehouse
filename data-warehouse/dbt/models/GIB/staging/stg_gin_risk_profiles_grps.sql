-- source: GIB.tq_gis.gin_risk_profiles_grps  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpgs_from') AS rpgs_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpgs_to')   AS rpgs_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpgs_no_risks') AS rpgs_no_risks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpgs_si')   AS rpgs_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpgs_premium') AS rpgs_premium,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_profiles_grps'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
