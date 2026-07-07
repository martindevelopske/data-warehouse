-- source: GIB.tq_gis.gin_web_reports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description') AS rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level') AS rpt_applctn_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active') AS rpt_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_sys_report') AS rpt_sys_report,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_path') AS rpt_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_static_report') AS rpt_static_report,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_quote_document') AS rpt_quote_document,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_traveller_document') AS rpt_traveller_document,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_certificate') AS rpt_certificate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_autoemailed_document') AS rpt_autoemailed_document,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_autoemailed_document_order') AS rpt_autoemailed_document_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_qrcode_applicable') AS rpt_qrcode_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_transaction_type') AS rpt_transaction_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_valuation_report') AS rpt_valuation_report,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_proposal_doc') AS rpt_proposal_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_file_name') AS rpt_file_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_risk_doc') AS rpt_risk_doc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
