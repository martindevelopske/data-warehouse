-- source: GIB.tq_gis.gin_sus_uw_doc_reqrd_submtd  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdocr_code') AS usdocr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdocr_sclrd_code') AS usdocr_sclrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdocr_ipu_code') AS usdocr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_submited') AS usdocr_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_date_s') AS usdocr_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_ref_no') AS usdocr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_rmrk') AS usdocr_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_user_receivd') AS usdocr_user_receivd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_mandtry') AS usdocr_mandtry,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usdocr_date') AS usdocr_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdocr_docr_id') AS usdocr_docr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdocr_id') AS usdocr_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sus_uw_doc_reqrd_submtd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
