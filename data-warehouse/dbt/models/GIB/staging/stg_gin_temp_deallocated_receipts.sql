-- source: GIB.tq_gis.gin_temp_deallocated_receipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdr_code')  AS tdr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdr_cr_mtran_no') AS tdr_cr_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdr_dr_mtran_no') AS tdr_dr_mtran_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_deallocated_receipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
