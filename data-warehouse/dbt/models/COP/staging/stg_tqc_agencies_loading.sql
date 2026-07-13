-- source: COP.tq_crm.tqc_agencies_loading  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code')) AS agnl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_act_code')) AS agnl_agn_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_sht_desc')) AS agnl_agn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_name')) AS agnl_agn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_PHYSICAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_physical_address')) AS agnl_agn_physical_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_POSTAL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_postal_address')) AS agnl_agn_postal_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_twn_code')) AS agnl_agn_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_cou_code')) AS agnl_agn_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address')) AS agnl_agn_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_contact_person')) AS agnl_agn_contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no')) AS agnl_agn_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CREDIT_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CREDIT_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_credit_allowed')) AS agnl_agn_credit_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_date_created')) AS agnl_agn_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_created_by')) AS agnl_agn_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_brn_code')) AS agnl_agn_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_RUNOFF'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_RUNOFF'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_runoff')) AS agnl_agn_runoff,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CRDT_RTING'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_CRDT_RTING'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_crdt_rting')) AS agnl_agn_crdt_rting,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_loaded')) AS agnl_loaded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_system')) AS agnl_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agencies_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
