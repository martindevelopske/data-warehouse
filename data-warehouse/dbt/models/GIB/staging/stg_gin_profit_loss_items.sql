-- source: GIB.tq_gis.gin_profit_loss_items  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpli_code') AS gpli_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpli_item') AS gpli_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpli_description') AS gpli_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpli_sum_insured') AS gpli_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpli_ipu_code') AS gpli_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpli_qr_code') AS gpli_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpli_qsr_code') AS gpli_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpli_item_value') AS gpli_item_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_profit_loss_items'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
