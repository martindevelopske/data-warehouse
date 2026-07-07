-- source: GIB.tq_gis.tex_certificates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_code')   AS tc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_allocated') AS tc_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_allocation_rmks') AS tc_allocation_rmks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_cancellation_rmks') AS tc_cancellation_rmks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_cancelled') AS tc_cancelled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_cer_cert_no') AS tc_cer_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_certificate_group') AS tc_certificate_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_cert_url') AS tc_cert_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_client_email') AS tc_client_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_wet')   AS tc_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_pol_policy_no') AS tc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_prevcover_end_dt') AS tc_prevcover_end_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_pcq_code') AS tc_pcq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_request_number') AS tc_request_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_wef')   AS tc_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_status_dt') AS tc_status_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_trans_no') AS tc_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_type_of_certificate') AS tc_type_of_certificate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_validated') AS tc_validated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_validation_rmks') AS tc_validation_rmks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tc_vehicle_reg_no') AS tc_vehicle_reg_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_incoiming_request_id') AS tc_incoiming_request_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_insurer_id') AS tc_insurer_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_pol_code') AS tc_pol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tc_risk_code') AS tc_risk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
