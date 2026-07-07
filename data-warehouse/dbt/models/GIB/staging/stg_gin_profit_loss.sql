-- source: GIB.tq_gis.gin_profit_loss  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpl_item') AS gpl_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpl_description') AS gpl_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_sum_insured') AS gpl_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_ipu_code') AS gpl_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_indemnity_rate') AS gpl_indemnity_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_indemnity_prd') AS gpl_indemnity_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpl_business') AS gpl_business,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_qr_code') AS gpl_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_qsr_code') AS gpl_qsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpl_code')  AS gpl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpl_excess_time') AS gpl_excess_time,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_profit_loss'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
