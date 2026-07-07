-- source: GIB.tq_gis.gin_pol_interest_parties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pip_code')  AS pip_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_name') AS pip_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_remarks') AS pip_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_type') AS pip_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_brn_name') AS pip_brn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_postal_addr') AS pip_postal_addr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pip_postal_code') AS pip_postal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_email_addr') AS pip_email_addr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pip_polin_code') AS pip_polin_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pip_tel_no') AS pip_tel_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_interest_parties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
