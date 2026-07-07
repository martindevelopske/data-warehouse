-- source: CRM.tq_crm.tqc_branch_names  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_code')  AS bns_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_sht_desc') AS bns_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_name') AS bns_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_phy_addrs') AS bns_phy_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_email_addrs') AS bns_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_post_addrs') AS bns_post_addrs,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_twn_code') AS bns_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_cou_code') AS bns_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_contact') AS bns_contact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_manager') AS bns_manager,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_tel')  AS bns_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_fax')  AS bns_fax,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_state_code') AS bns_state_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_acc_type') AS bns_acc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_region') AS bns_region,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bns_post_code') AS bns_post_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_sms_source_code') AS bns_sms_source_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_created_by') AS bns_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_created_date') AS bns_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_modified_by') AS bns_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_modified_date') AS bns_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_email_from') AS bns_email_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_logo') AS bns_logo,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'organization_id') AS organization_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bns_organization_id') AS bns_organization_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_names'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
