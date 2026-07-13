-- source: COP.tq_crm.tqc_agency_holding_company  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AHC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ahc_code')) AS ahc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_name')) AS ahc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_postal_address')) AS ahc_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_physical_address')) AS ahc_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_TELEPHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_TELEPHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_telephone_number')) AS ahc_telephone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_MOBILE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_mobile_number')) AS ahc_mobile_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AHC_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'AHC_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ahc_contact_person')) AS ahc_contact_person,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_holding_company'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
