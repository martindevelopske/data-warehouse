-- source: GIB.tq_gis.gin_policy_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpp_code')  AS gpp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpp_per_sht_desc') AS gpp_per_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpp_per_code') AS gpp_per_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpp_pol_batch_no') AS gpp_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpp_pol_policy_no') AS gpp_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
