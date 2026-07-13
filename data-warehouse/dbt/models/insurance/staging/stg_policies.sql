-- source: insurance.public.policies  topic: insurance_public_reference
SELECT DISTINCT
  JSONExtractInt(if(op = 'd', before_data, after_data), 'policy_id')   AS policy_id,
  JSONExtractInt(if(op = 'd', before_data, after_data), 'client_id')   AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premium')   AS premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'effective_date') AS effective_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.insurance_public_reference
WHERE lower(source_table) = 'policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
