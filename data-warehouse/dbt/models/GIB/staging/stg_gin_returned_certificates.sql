-- source: GIB.tq_gis.gin_returned_certificates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_code')  AS gnr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_cert_no') AS gnr_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_insured') AS gnr_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_policy_no') AS gnr_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_risk_id') AS gnr_risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_wef')  AS gnr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_wet')  AS gnr_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_cover_type') AS gnr_cover_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_issue_date') AS gnr_issue_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_risk_note') AS gnr_risk_note,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_issued_by') AS gnr_issued_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_status') AS gnr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_remarks') AS gnr_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_processed') AS gnr_processed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_done_by') AS gnr_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_allocated') AS gnr_allocated,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_ipu_code') AS gnr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_ct_sht_desc') AS gnr_ct_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_ct_code') AS gnr_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_agc_code') AS gnr_agc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_prcsd_remarks') AS gnr_prcsd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_load_status') AS gnr_load_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_returned_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
