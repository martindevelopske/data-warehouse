-- source: GIB.tq_gis.gin_med_benefits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_code')   AS mb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_qsr_code') AS mb_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_qr_code') AS mb_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_ipu_code') AS mb_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_item_no') AS mb_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mb_item')  AS mb_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mb_desc')  AS mb_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mb_value')  AS mb_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_med_benefits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
