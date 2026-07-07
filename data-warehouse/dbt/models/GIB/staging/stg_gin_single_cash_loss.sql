-- source: GIB.tq_gis.gin_single_cash_loss  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scashl_code') AS scashl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scashl_cmb_claim_no') AS scashl_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scashl_claim_date') AS scashl_claim_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scashl_amount') AS scashl_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_single_cash_loss'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
