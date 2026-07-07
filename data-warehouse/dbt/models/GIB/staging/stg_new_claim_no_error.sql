-- source: GIB.tq_gis.new_claim_no_error  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_claimno') AS new_claimno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_claim_no') AS old_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_msg')  AS err_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'new_claim_no_error'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
