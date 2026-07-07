-- source: GIB.tq_gis.gin_rgstd_clmt_dv_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcd_code') AS rgcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcd_reg_clmt_code') AS rgcd_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcd_date_changed') AS rgcd_date_changed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcd_div_no') AS rgcd_div_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rgcd_status') AS rgcd_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rgcd_user') AS rgcd_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rgstd_clmt_dv_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
