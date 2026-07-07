-- source: GIB.tq_gis.gin_msg_templates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_code') AS msgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sht_desc') AS msgt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg') AS msgt_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_subject') AS msgt_msg_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_not_code') AS msgt_not_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_not_rec_code') AS msgt_not_rec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_class') AS msgt_class,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_pro_code') AS msgt_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_msg_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
