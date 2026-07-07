-- source: CRM.tq_crm.sp_dataload  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'code')     AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contact_person') AS contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address') AS physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address') AS postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tel_no')   AS tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fax')      AS fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')   AS pin_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')    AS id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_type') AS account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postal_code') AS postal_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'sp_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
