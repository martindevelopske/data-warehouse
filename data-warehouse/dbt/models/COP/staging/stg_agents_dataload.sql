-- source: COP.tq_crm.agents_dataload  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code')) AS agent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code')) AS agent_unit_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_agency_code')) AS agent_agency_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UNIT_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'UNIT_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'unit_manager')) AS unit_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENCY_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENCY_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'agency_manager')) AS agency_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRANCH_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRANCH_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'branch_manager')) AS branch_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REGIONAL_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'REGIONAL_MANAGER'), JSONExtractString(if(op = 'd', before_data, after_data), 'regional_manager')) AS regional_manager,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date')) AS joining_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name')) AS agent_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'contact_person')) AS contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'physical_address')) AS physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'postal_address')) AS postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tel_no')) AS tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'fax')) AS fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gender')) AS gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LICENCE_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LICENCE_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'licence_status')) AS licence_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TERMINATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TERMINATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'terminated')) AS terminated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TERMINATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TERMINATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'terminated_date')) AS terminated_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMM_ADV_BAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMM_ADV_BAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'comm_adv_bal')) AS comm_adv_bal,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status')) AS agent_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PIN_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'pin_no')) AS pin_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'email')) AS email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'town')) AS town,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'country')) AS country,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_no')) AS id_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNT_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCOUNT_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'account_type')) AS account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTAL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'postal_code')) AS postal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BALANCE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BALANCE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')) AS balance,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRANCH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRANCH_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'branch_code')) AS branch_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'agents_dataload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
