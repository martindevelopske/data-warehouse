-- source: GIB.tq_gis.deleted_pa_receipts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_ref_no') AS mtran_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_rct_code') AS mtran_rct_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'deleted_pa_receipts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
