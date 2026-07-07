-- source: CRM.tq_crm.tqc_agencies_loading  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code') AS agnl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_act_code') AS agnl_agn_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_sht_desc') AS agnl_agn_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_name') AS agnl_agn_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_physical_address') AS agnl_agn_physical_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_postal_address') AS agnl_agn_postal_address,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_twn_code') AS agnl_agn_twn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_cou_code') AS agnl_agn_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address') AS agnl_agn_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_contact_person') AS agnl_agn_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no') AS agnl_agn_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_credit_allowed') AS agnl_agn_credit_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_date_created') AS agnl_agn_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_created_by') AS agnl_agn_created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_brn_code') AS agnl_agn_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_runoff') AS agnl_agn_runoff,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_crdt_rting') AS agnl_agn_crdt_rting,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_loaded') AS agnl_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_system') AS agnl_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agencies_loading'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
