-- source: CRM.tq_crm.tqc_sub_agencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsa_code')  AS tsa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_name') AS tsa_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_location') AS tsa_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_contact_person') AS tsa_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_address') AS tsa_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_tel_no') AS tsa_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsa_status') AS tsa_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsa_agn_code') AS tsa_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sub_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
