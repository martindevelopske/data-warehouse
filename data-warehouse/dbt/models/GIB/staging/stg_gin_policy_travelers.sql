-- source: GIB.tq_gis.gin_policy_travelers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_code') AS quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'surname')  AS surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'other_names') AS other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passport') AS passport,
  JSONExtractString(if(op = 'd', before_data, after_data), 'beneficiary') AS beneficiary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tel_number') AS tel_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_travelers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
