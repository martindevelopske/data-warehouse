-- source: GIB.tq_gis.gin_gspa_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gspa_code') AS gspa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gspa_ipu_code') AS gspa_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_name') AS gspa_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_class') AS gspa_class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_beneficiary') AS gspa_beneficiary,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gspa_qr_code') AS gspa_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gspa_qsr_code') AS gspa_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_phone_no') AS gspa_phone_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_id_no') AS gspa_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_pin') AS gspa_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_email') AS gspa_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gspa_paben_code') AS gspa_paben_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gspa_dob') AS gspa_dob,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_gspa_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
