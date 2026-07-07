-- source: GIB.tq_gis.temp_agn_crdt  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agn_acc_code') AS agn_acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_name') AS acc_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'credit_limit') AS credit_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_agn_crdt'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
