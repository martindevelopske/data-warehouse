-- source: CRM.tq_crm.tqc_acc_contacts_pwd_hist  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accph_code') AS accph_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accph_accc_code') AS accph_accc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accph_accc_username') AS accph_accc_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accph_pwd') AS accph_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accph_pwd_change_dt') AS accph_pwd_change_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_change_by') AS accc_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_acc_contacts_pwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
