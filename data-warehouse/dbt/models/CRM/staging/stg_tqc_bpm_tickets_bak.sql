-- source: CRM.tq_crm.tqc_bpm_tickets_bak  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_code') AS tckt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_sys_code') AS tckt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_sys_module') AS tckt_sys_module,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_clnt_code') AS tckt_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_agn_code') AS tckt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_pol_code') AS tckt_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_pol_no') AS tckt_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_clm_no') AS tckt_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_quot_code') AS tckt_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_by')  AS tckt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_date') AS tckt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_process_id') AS tckt_process_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_quo_no') AS tckt_quo_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_sprsa_code') AS tckt_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_endr_code') AS tckt_endr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_prod_type') AS tckt_prod_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_to')  AS tckt_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_remarks') AS tckt_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_endorsement') AS tckt_endorsement,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_transno') AS tckt_transno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tckt_active') AS tckt_active,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tckt_prp_code') AS tckt_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_bpm_tickets_bak'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
