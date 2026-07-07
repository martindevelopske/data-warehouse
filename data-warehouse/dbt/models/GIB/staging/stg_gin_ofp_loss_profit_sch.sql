-- source: GIB.tq_gis.gin_ofp_loss_profit_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'olp_code')  AS olp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'olp_ipu_code') AS olp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'olp_gross_rev_amt') AS olp_gross_rev_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'olp_limit_desc') AS olp_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'olp_item_no') AS olp_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'olp_qr_code') AS olp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'olp_qsr_code') AS olp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_loss_profit_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
