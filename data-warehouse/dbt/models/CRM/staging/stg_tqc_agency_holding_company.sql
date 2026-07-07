-- source: CRM.tq_crm.tqc_agency_holding_company  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahc_code')  AS ahc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_name') AS ahc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_postal_address') AS ahc_postal_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_physical_address') AS ahc_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_telephone_number') AS ahc_telephone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_mobile_number') AS ahc_mobile_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_contact_person') AS ahc_contact_person,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_holding_company'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
