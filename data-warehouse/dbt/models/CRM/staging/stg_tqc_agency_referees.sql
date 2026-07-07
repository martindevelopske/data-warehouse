-- source: CRM.tq_crm.tqc_agency_referees  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_code') AS aref_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_name') AS aref_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_physical_address') AS aref_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_postal_address') AS aref_postal_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_twn_code') AS aref_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_cou_code') AS aref_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_email_address') AS aref_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_tel') AS aref_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_id_no') AS aref_id_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aref_agn_code') AS aref_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_agat_id') AS aref_agat_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_preferred_comm_channel') AS aref_preferred_comm_channel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aref_status') AS aref_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_referees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
