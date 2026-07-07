-- source: GIB.tq_gis.gin_ins_quots  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insq_code') AS insq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insq_quot_code') AS insq_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insq_agn_code') AS insq_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insq_premium') AS insq_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insq_comm_amt') AS insq_comm_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_quots'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
