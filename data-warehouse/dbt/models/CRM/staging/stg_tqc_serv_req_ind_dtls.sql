-- source: CRM.tq_crm.tqc_serv_req_ind_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srid_code') AS srid_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srid_name') AS srid_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srid_telephone') AS srid_telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srid_email_address') AS srid_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srid_physical_address') AS srid_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srid_id_number') AS srid_id_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_req_ind_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
