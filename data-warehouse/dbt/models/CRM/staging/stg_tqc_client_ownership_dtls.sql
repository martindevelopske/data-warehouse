-- source: CRM.tq_crm.tqc_client_ownership_dtls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_code')  AS own_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_tpa_code') AS own_tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_id_number') AS own_id_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_name') AS own_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_contact_person_phone') AS own_contact_person_phone,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'own_percent_ownership') AS own_percent_ownership,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_created_by') AS own_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_created_date') AS own_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_modified_by') AS own_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'own_modified_date') AS own_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_ownership_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
