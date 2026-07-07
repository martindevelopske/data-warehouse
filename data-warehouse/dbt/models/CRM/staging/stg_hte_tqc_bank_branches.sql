-- source: CRM.tq_crm.hte_tqc_bank_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_bnk_code') AS bbr_bnk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_brn_code') AS bbr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_code')  AS bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_created_date') AS bbr_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_modified_date') AS bbr_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_person_cou_code') AS bbr_person_cou_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_twn_code') AS bbr_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_branch_name') AS bbr_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_created_by') AS bbr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_dd_supported') AS bbr_dd_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_eft_supported') AS bbr_eft_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_email') AS bbr_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_modified_by') AS bbr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_email') AS bbr_person_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_name') AS bbr_person_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_phone') AS bbr_person_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_physical_addrs') AS bbr_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_postal_addrs') AS bbr_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_ref_code') AS bbr_ref_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_sht_desc') AS bbr_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_bank_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
