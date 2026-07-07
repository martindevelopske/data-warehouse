-- source: GIB.tq_gis.gin_event_accumulation  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evacc_code') AS evacc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evacc_cmb_claim_no') AS evacc_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evacc_eve_code') AS evacc_eve_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'evacc_date') AS evacc_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'evacc_amount') AS evacc_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_event_accumulation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
