-- source: GIB.tq_gis.gin_profit_loss_exp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_code') AS gple_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_item_no') AS gple_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gple_desc') AS gple_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gple_limit_amt') AS gple_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_gpl_code') AS gple_gpl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_ipu_code') AS gple_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_qr_code') AS gple_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gple_qsr_code') AS gple_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_profit_loss_exp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
