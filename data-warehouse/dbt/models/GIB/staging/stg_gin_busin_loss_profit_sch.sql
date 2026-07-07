-- source: GIB.tq_gis.gin_busin_loss_profit_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'blp_code')  AS blp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'blp_ipu_code') AS blp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blp_item') AS blp_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blp_si')   AS blp_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'blp_item_no') AS blp_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'blp_qr_code') AS blp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'blp_qsr_code') AS blp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_loss_profit_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
