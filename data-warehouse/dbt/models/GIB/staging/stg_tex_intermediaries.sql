-- source: GIB.tq_gis.tex_intermediaries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_code')  AS int_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'int_sht_desc') AS int_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'int_email_address') AS int_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'int_name') AS int_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'int_reg_code') AS int_reg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'int_tel_no') AS int_tel_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_act_code') AS int_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'int_brn_code') AS int_brn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_intermediaries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
