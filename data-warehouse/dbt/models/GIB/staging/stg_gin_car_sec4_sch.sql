-- source: GIB.tq_gis.gin_car_sec4_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcss_code') AS gcss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcss_ipu_code') AS gcss_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcss_item') AS gcss_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcss_indemnity_limit') AS gcss_indemnity_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcss_deductibles') AS gcss_deductibles,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcss_item_no') AS gcss_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcss_deductible_yn') AS gcss_deductible_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcss_qr_code') AS gcss_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcss_qsr_code') AS gcss_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_sec4_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
