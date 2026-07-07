-- source: GIB.tq_gis.gin_web_vehicle_reg_regex  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vehicle_regex_code') AS vehicle_regex_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'regex_scl_code') AS regex_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'regex')    AS regex,
  JSONExtractString(if(op = 'd', before_data, after_data), 'placeholder') AS placeholder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'call_ims') AS call_ims,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'min_seat')  AS min_seat,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'max_seat')  AS max_seat,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_vehicle_reg_regex'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
