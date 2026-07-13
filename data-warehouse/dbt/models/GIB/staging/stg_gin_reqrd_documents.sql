-- source: GIB.tq_gis.gin_reqrd_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_id')   AS rdoc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_sht_desc') AS rdoc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_desc') AS rdoc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_mandtry') AS rdoc_mandtry,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_nb_doc') AS rdoc_nb_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_en_doc') AS rdoc_en_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_rn_doc') AS rdoc_rn_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_cert_doc') AS rdoc_cert_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_clm_lop_doc') AS rdoc_clm_lop_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_clm_pay_doc') AS rdoc_clm_pay_doc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_valid_prd') AS rdoc_valid_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_valid_prd_type') AS rdoc_valid_prd_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_date_submitted') AS rdoc_date_submitted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_date_received') AS rdoc_date_received,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_ed_code') AS rdoc_ed_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reqrd_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
