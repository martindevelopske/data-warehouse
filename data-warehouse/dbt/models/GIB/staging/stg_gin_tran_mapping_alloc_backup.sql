-- source: GIB.tq_gis.gin_tran_mapping_alloc_backup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_mtran_no') AS tmap_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_mtran_ref_no') AS tmap_mtran_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_check_mtran_no') AS tmap_check_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_amount') AS tmap_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_drcr') AS tmap_drcr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_check_mtran_ref_no') AS tmap_check_mtran_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_posting_date') AS tmap_posting_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_posted_by') AS tmap_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_status') AS tmap_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_code') AS tmap_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmap_amount_b4_cleaning') AS tmap_amount_b4_cleaning,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_cleaned') AS tmap_cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmap_undo_remarks') AS tmap_undo_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tran_mapping_alloc_backup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
