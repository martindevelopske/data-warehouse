-- source: insurance.public.claims  topic: insurance_public_reference
SELECT DISTINCT
  JSONExtractInt(if(op = 'd', before_data, after_data), 'claim_id')    AS claim_id,
  JSONExtractInt(if(op = 'd', before_data, after_data), 'policy_id')   AS policy_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.insurance_public_reference
WHERE lower(source_table) = 'claims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
