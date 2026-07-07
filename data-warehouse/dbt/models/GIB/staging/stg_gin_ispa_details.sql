-- source: GIB.tq_gis.gin_ispa_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_code') AS ispa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_ipu_code') AS ispa_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_name') AS ispa_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_age')  AS ispa_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_id')  AS ispa_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_phone') AS ispa_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_scope') AS ispa_scope,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_qr_code') AS ispa_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_qsr_code') AS ispa_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_ben_relation') AS ispa_ben_relation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_dob') AS ispa_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_event') AS ispa_event,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ispa_passport_no') AS ispa_passport_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ispa_paben_code') AS ispa_paben_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ispa_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
