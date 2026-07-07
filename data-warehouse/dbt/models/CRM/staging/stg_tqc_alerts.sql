-- source: CRM.tq_crm.tqc_alerts  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_code') AS alrts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_alrt_code') AS alrts_alrt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_sys_code') AS alrts_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_agn_code') AS alrts_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_clnt_code') AS alrts_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_description') AS alrts_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_date') AS alrts_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_period') AS alrts_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_user_code') AS alrts_user_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_dest_code') AS alrts_dest_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_dest_type') AS alrts_dest_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_sht_desc') AS alrts_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_status') AS alrts_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_msgt_code') AS alrts_msgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_screen') AS alrts_screen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_prepared_by') AS alrts_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_prepare_date') AS alrts_prepare_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_quot_code') AS alrts_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_quot_no') AS alrts_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_pol_batch_no') AS alrts_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_pol_policy_no') AS alrts_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_claim_no') AS alrts_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alrts_to_send_date') AS alrts_to_send_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_email_code') AS alrts_email_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_ddd_code') AS alrts_ddd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrts_ddh_code') AS alrts_ddh_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_alerts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
