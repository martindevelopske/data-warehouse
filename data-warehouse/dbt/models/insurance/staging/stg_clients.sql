-- source: insurance.public.clients  topic: insurance_public_reference
SELECT DISTINCT
  JSONExtractInt(if(op = 'd', before_data, after_data), 'client_id')   AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone')    AS phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.insurance_public_reference
WHERE lower(source_table) = 'clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
