-- source: GIB.tq_gis.gin_certificate_duplicates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_code')  AS gcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_cert_no') AS gcd_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_property_id') AS gcd_property_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_pol_batch_no') AS gcd_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_pcq_code') AS gcd_pcq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_date') AS gcd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_error') AS gcd_error,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_session') AS gcd_session,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_certificate_duplicates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
