-- source: GIB.tq_gis.gin_survey_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srvd_code') AS srvd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srvd_srv_code') AS srvd_srv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srvd_doc_name') AS srvd_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srvd_doc_path') AS srvd_doc_path,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srvd_pol_batch_no') AS srvd_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srvd_ipu_code') AS srvd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srvd_prp_code') AS srvd_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_survey_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
