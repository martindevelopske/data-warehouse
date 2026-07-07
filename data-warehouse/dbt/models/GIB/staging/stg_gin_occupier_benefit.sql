-- source: GIB.tq_gis.gin_occupier_benefit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocb_code')  AS ocb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocb_ipu_code') AS ocb_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocb_qr_code') AS ocb_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ocb_ben_desc') AS ocb_ben_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ocb_limit') AS ocb_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocb_item_no') AS ocb_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_occupier_benefit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
