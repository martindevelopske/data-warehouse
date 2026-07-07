-- source: GIB.tq_gis.gin_web_travellers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_code') AS trvl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_ipu_code') AS trvl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_name') AS trvl_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_age')  AS trvl_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_destination') AS trvl_destination,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_wef') AS trvl_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_wet') AS trvl_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_owner') AS trvl_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_dob') AS trvl_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_kin') AS trvl_kin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_contact') AS trvl_contact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_passport_no') AS trvl_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_from_location') AS trvl_from_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_quote_passport_no') AS trvl_quote_passport_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_qr_code') AS trvl_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_quot_code') AS trvl_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_email') AS trvl_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_clnt_code') AS trvl_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trvl_wcou_id') AS trvl_wcou_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_id_number') AS trvl_id_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_organisation') AS trvl_organisation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trvl_pin') AS trvl_pin,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_travellers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
