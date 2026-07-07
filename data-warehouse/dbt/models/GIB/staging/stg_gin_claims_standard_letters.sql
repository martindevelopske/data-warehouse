-- source: GIB.tq_gis.gin_claims_standard_letters  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'std_code')  AS std_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'std_letter_name') AS std_letter_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'std_pro_code') AS std_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claims_standard_letters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
