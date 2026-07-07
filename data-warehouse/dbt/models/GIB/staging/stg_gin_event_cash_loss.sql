-- source: GIB.tq_gis.gin_event_cash_loss  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecashl_code') AS ecashl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecashl_eve_code') AS ecashl_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ecashl_event_date') AS ecashl_event_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ecashl_amount') AS ecashl_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_event_cash_loss'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
