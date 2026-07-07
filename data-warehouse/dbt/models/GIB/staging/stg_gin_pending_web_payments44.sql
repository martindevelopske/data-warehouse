-- source: GIB.tq_gis.gin_pending_web_payments44  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_code') AS gpw_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_code1') AS gpw_trans_code1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_amt') AS gpw_trans_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpw_trans_amt3') AS gpw_trans_amt3,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_code5') AS gpw_trans_code5,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_amt6') AS gpw_trans_amt6,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_amt7') AS gpw_trans_amt7,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pending_web_payments44'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
