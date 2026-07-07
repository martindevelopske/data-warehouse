-- source: GIB.tq_gis.gin_temp_clms_upload_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_rejected') AS cmb_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rejected_reason') AS rejected_reason,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rejected_amt') AS rejected_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_rejected_dt') AS cmb_rejected_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_clms_upload_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
