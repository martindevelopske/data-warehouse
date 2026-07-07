-- source: GIB.tq_gis.gin_policy_allocations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pal_code')  AS pal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pal_pol_batch_no') AS pal_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pal_mtran_no') AS pal_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pal_ref_no') AS pal_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pal_amount') AS pal_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pal_comm_inclusive') AS pal_comm_inclusive,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pal_narration') AS pal_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pal_mtran_ref_no') AS pal_mtran_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pal_vat_inclusive') AS pal_vat_inclusive,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pal_mtran_bal') AS pal_mtran_bal,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_allocations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
