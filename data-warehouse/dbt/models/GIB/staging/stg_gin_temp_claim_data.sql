-- source: GIB.tq_gis.gin_temp_claim_data  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch')   AS branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_date_time') AS cmb_loss_date_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_time') AS cmb_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_group') AS class_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sub_class') AS sub_class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policy_number') AS policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'endorsement_number') AS endorsement_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risk_id')  AS risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert')     AS cert,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_issue_date') AS cert_issue_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_wef') AS cert_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_wet') AS cert_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_issued_by') AS cert_issued_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'incurred')  AS incurred,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_loss_desc') AS cmb_loss_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_ipu_code') AS cmb_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_claim_data'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
