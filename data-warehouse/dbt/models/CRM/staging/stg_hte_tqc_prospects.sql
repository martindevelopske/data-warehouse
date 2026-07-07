-- source: CRM.tq_crm.hte_tqc_prospects  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_lds_code') AS prs_lds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_postal_code') AS prs_postal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_date') AS created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date') AS modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_code')  AS prs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_cou_code') AS prs_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_dob')  AS prs_dob,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_org_code') AS prs_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_pa_code') AS prs_pa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_twn_code') AS prs_twn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by') AS modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_clnt_type') AS prs_clnt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_contact') AS prs_contact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_contact_tel') AS prs_contact_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_email_addrs') AS prs_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_id_reg_no') AS prs_id_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_mobile_no') AS prs_mobile_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_other_names') AS prs_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_physical_addrs') AS prs_physical_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_pin')  AS prs_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_postal_addrs') AS prs_postal_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_surname') AS prs_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_tel_no') AS prs_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_type') AS prs_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_prospects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
