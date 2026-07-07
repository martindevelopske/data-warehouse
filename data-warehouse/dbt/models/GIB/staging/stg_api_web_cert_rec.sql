-- source: GIB.tq_gis.api_web_cert_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcr_code')  AS wcr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcr_ipuw_id') AS wcr_ipuw_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcr_polw_id') AS wcr_polw_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_trans_no') AS wcr_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_request_number') AS wcr_request_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_wef')  AS wcr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_wet')  AS wcr_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_cert_type') AS wcr_cert_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_property_id') AS wcr_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_issue_dt') AS wcr_issue_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_cer_cert_no') AS wcr_cer_cert_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcr_ipu_code') AS wcr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_status') AS wcr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcr_status_remarks') AS wcr_status_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_cert_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
