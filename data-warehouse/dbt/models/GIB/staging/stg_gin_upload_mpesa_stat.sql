-- source: GIB.tq_gis.gin_upload_mpesa_stat  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ums_trans_code') AS ums_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ums_trx_date') AS ums_trx_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ums_trans_amt') AS ums_trans_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ums_trans_details') AS ums_trans_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ums_sender_details') AS ums_sender_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ums_new_acc') AS ums_new_acc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_upload_mpesa_stat'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
