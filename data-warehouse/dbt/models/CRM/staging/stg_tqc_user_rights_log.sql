-- source: CRM.tq_crm.tqc_user_rights_log  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_code')  AS url_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_usr_code') AS url_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_usr_username') AS url_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprc_process') AS url_sprc_process,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprca_sht_desc') AS url_sprca_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprsa_sub_area') AS url_sprsa_sub_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_prcs_area') AS url_prcs_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_prsc_sub_area') AS url_prsc_sub_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sys_code') AS url_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_srls_code') AS url_srls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_amount') AS url_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_dr_cr') AS url_dr_cr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_usr_name') AS url_usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_log_date') AS url_log_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_reason') AS url_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprsa_type') AS url_sprsa_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprc_sht_desc') AS url_sprc_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_user_rights_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
