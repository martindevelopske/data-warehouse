-- source: CRM.tq_crm.tqc_incidents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_code')  AS inc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_brn_code') AS inc_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_dep_code') AS inc_dep_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_inct_code') AS inc_inct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_inct_sht_desc') AS inc_inct_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_date') AS inc_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_origin') AS inc_origin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_addressed_to') AS inc_addressed_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_received_by') AS inc_received_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_remarks') AS inc_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_pol_code') AS inc_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_pol_policy_no') AS inc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_pol_ren_endos_no') AS inc_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_clm_no') AS inc_clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_ppr_code') AS inc_ppr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_mkt_prop_no') AS inc_mkt_prop_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'incc_mailed') AS incc_mailed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_idep_code') AS inc_idep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_receipt_dt') AS inc_receipt_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_brn_from') AS inc_brn_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_proposal_no') AS inc_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_quot_no') AS inc_quot_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_sht_desc') AS inc_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_email_code') AS inc_email_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_sms_code') AS inc_sms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_edocs_code') AS inc_edocs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'inc_depict_code') AS inc_depict_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_idep_sht_desc') AS inc_idep_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'inc_send_email') AS inc_send_email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_incidents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
