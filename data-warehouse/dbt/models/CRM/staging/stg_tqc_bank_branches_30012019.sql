-- source: CRM.tq_crm.tqc_bank_branches_30012019  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_code')  AS bbr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_bnk_code') AS bbr_bnk_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_branch_name') AS bbr_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_remarks') AS bbr_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_sht_desc') AS bbr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_ref_code') AS bbr_ref_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_eft_supported') AS bbr_eft_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_dd_supported') AS bbr_dd_supported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_date_created') AS bbr_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_created_by') AS bbr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_physical_addrs') AS bbr_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_postal_addrs') AS bbr_postal_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_kba_code') AS bbr_kba_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_bnkt_code') AS bbr_bnkt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_bnkt_sht_desc') AS bbr_bnkt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_email') AS bbr_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_name') AS bbr_person_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_email') AS bbr_person_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_cou_code') AS bbr_person_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbr_person_phone') AS bbr_person_phone,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_ter_code') AS bbr_ter_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_brn_code') AS bbr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbr_parent_code') AS bbr_parent_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bank_branches_30012019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
