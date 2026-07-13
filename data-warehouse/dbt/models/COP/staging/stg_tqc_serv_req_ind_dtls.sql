-- source: COP.tq_crm.tqc_serv_req_ind_dtls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRID_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srid_code')) AS srid_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRID_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'srid_name')) AS srid_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRID_TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srid_telephone')) AS srid_telephone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRID_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'srid_email_address')) AS srid_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRID_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'srid_physical_address')) AS srid_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRID_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRID_ID_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'srid_id_number')) AS srid_id_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_req_ind_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
