-- source: CRM.tq_crm.lms_hrchy_comm_ov  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_code')  AS hco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_opri_code') AS hco_opri_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hco_rct_date') AS hco_rct_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_div_head_agn_code') AS hco_from_div_head_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_div_head_agn_code') AS hco_to_div_head_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_rank') AS hco_from_rank,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_rank') AS hco_to_rank,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_amt')   AS hco_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ov_comm_rate') AS hco_ov_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ov_comm_amt') AS hco_ov_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_wht_rate') AS hco_wht_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_wht_amt') AS hco_wht_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hco_ov_type') AS hco_ov_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_dlt_code') AS hco_dlt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_ci_code') AS hco_ci_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_from_osd_id') AS hco_from_osd_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_to_osd_id') AS hco_to_osd_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hco_pndpo_code') AS hco_pndpo_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'lms_hrchy_comm_ov'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
