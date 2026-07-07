-- source: CRM.tq_crm.tqc_bancassurance_branches  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_code')  AS bbb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bbr_code') AS bbb_bbr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_branch_name') AS bbb_branch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_remarks') AS bbb_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_sht_desc') AS bbb_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_date_created') AS bbb_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_created_by') AS bbb_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_physical_addrs') AS bbb_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_postal_addrs') AS bbb_postal_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_kba_code') AS bbb_kba_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_bnkt_code') AS bbb_bnkt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_bnkt_sht_desc') AS bbb_bnkt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_email') AS bbb_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_name') AS bbb_person_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_email') AS bbb_person_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_cou_code') AS bbb_person_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbb_person_phone') AS bbb_person_phone,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbb_ter_code') AS bbb_ter_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bancassurance_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
