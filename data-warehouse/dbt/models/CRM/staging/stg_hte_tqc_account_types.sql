-- source: CRM.tq_crm.hte_tqc_account_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')  AS act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_comm_reserve_rate') AS act_comm_reserve_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_commision_levy_rate') AS act_commision_levy_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_lta_whtx_rate') AS act_lta_whtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_max_adv_amt') AS act_max_adv_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_overide_rate') AS act_overide_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_vat_rate') AS act_vat_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_wthtx_rate') AS act_wthtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_created_date') AS act_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_max_adv_rpymt_prd') AS act_max_adv_rpymt_prd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_modified_date') AS act_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_org_code') AS act_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_account_type') AS act_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_created_by') AS act_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_format') AS act_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_serial_format') AS act_id_serial_format,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_modified_by') AS act_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_no_gen_code') AS act_no_gen_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_odl_code') AS act_odl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_rcpts_include_comm') AS act_rcpts_include_comm,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_type_id') AS act_type_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_type_sht_desc') AS act_type_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_account_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
