-- source: GIB.tq_gis.gin_rescue_services  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rs_code')   AS rs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_sht_desc') AS rs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rs_spr_code') AS rs_spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_appl_lvl') AS rs_appl_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_desc')  AS rs_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_remarks') AS rs_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_gl_acc_no') AS rs_gl_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rs_type')  AS rs_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rescue_services'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
