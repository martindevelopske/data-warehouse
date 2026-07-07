-- source: GIB.tq_gis.gin_dispatch_docs29072024  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_code')   AS dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_lvl') AS dd_doc_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_report_name') AS dd_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_report_desc') AS dd_report_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_report_code') AS dd_report_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_intro_report_code') AS dd_intro_report_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_dispatch_appl') AS dd_dispatch_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_header') AS dd_doc_header,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_footer') AS dd_doc_footer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_global_header_appl') AS dd_global_header_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_global_footer_appl') AS dd_global_footer_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_global_signature_appl') AS dd_global_signature_appl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_autosend') AS dd_doc_autosend,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_company_stamp_appl') AS dd_company_stamp_appl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_msgt_code') AS dd_msgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_type') AS dd_doc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_app_type') AS dd_app_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dispatch_docs29072024'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
