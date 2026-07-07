-- source: GIB.tq_gis.gin_ipay_logs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_source_ref') AS iopl_source_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_tstamp') AS iopl_tstamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_text') AS iopl_text,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_user') AS iopl_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_pass') AS iopl_pass,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_trans_code') AS iopl_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_accnumber') AS iopl_accnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_trx_date') AS iopl_trx_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_trx_time') AS iopl_trx_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_trans_amt') AS iopl_trans_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_sender') AS iopl_sender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_tq_status') AS iopl_tq_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_3rdparty_status') AS iopl_3rdparty_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_new_acc') AS iopl_new_acc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_paymode') AS iopl_paymode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_date') AS iopl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'iopl_code') AS iopl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'iopl_ewallet') AS iopl_ewallet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ipay_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
