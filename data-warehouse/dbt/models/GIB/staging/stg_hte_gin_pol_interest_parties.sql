-- source: GIB.tq_gis.hte_gin_pol_interest_parties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pip_code')  AS pip_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_remarks') AS pip_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_name') AS pip_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_pol_interest_parties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
