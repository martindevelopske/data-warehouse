-- source: COP.tq_crm.tqc_addresses_test  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADDR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_code')) AS addr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_created_by')) AS addr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_created_date')) AS addr_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_modified_by')) AS addr_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_modified_date')) AS addr_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_BOX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_BOX_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_box_no')) AS addr_box_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_ESTATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_ESTATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_estate')) AS addr_estate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_fax')) AS addr_fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_HOUSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_HOUSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_house')) AS addr_house,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_UTILITY_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_UTILITY_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_utility_address')) AS addr_utility_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_PHONENUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_PHONENUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_phonenumber')) AS addr_phonenumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_PHYSICAL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_PHYSICAL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_physical_addr')) AS addr_physical_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_postal_code')) AS addr_postal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_RESIDENCE_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_RESIDENCE_TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_residence_town')) AS addr_residence_town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_ROAD'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_ROAD'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_road')) AS addr_road,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_UTILITY_PROOF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_UTILITY_PROOF'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_utility_proof')) AS addr_utility_proof,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_ZIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_zip')) AS addr_zip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADDR_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_cou_code')) AS addr_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADDR_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_sts_code')) AS addr_sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_TOWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADDR_TOWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'addr_town_code')) AS addr_town_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEQUENCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEQUENCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sequence_name')) AS sequence_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXT_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXT_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'next_val')) AS next_val,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_TPA_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_TPA_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_tpa_code')) AS addr_tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADDR_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADDR_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'addr_phone_number')) AS addr_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_addresses_test'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
