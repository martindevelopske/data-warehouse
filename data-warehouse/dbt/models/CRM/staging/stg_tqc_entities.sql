-- source: CRM.tq_crm.tqc_entities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_code')  AS ent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_sht_desc') AS ent_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_name') AS ent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_physical_address') AS ent_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_postal_address') AS ent_postal_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_twn_code') AS ent_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_cou_code') AS ent_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_email_address') AS ent_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_fax')  AS ent_fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_status') AS ent_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_bbr_code') AS ent_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_bank_acc_no') AS ent_bank_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_zip')  AS ent_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_sms_tel') AS ent_sms_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_created_by') AS ent_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_date_created') AS ent_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_pin')  AS ent_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_tel1') AS ent_tel1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_acc_no') AS ent_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_status_remarks') AS ent_status_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_brn_code') AS ent_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_id_no') AS ent_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_tel2') AS ent_tel2,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ent_sec_code') AS ent_sec_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_runoff') AS ent_runoff,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_old_acc_no') AS ent_old_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_title') AS ent_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_wef')  AS ent_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_wet')  AS ent_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ent_contact_person') AS ent_contact_person,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_entities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
