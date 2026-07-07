-- source: GIB.tq_gis.gin_quote_travellers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_quote_code') AS trvl_quote_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_quote_ipu_code') AS trvl_quote_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_name') AS trvl_quote_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_quote_age') AS trvl_quote_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_destination') AS trvl_quote_destination,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_wef') AS trvl_quote_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_wet') AS trvl_quote_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_owner') AS trvl_quote_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_dob') AS trvl_quote_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_kin') AS trvl_quote_kin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_contact') AS trvl_quote_contact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_passport_no') AS trvl_quote_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_from_location') AS trvl_quote_from_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_quot_no') AS trvl_quote_quot_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quote_travellers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
