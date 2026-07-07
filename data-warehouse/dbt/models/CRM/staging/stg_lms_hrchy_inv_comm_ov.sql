-- source: CRM.tq_crm.lms_hrchy_inv_comm_ov  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_code') AS hico_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_pndpo_code') AS hico_pndpo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hico_rct_date') AS hico_rct_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_agn_code') AS hico_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_agn_code') AS hico_ov_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_agnh_rank') AS hico_agnh_rank,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_referring_agn_rank') AS hico_referring_agn_rank,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_amt')  AS hico_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_comm_rate') AS hico_ov_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_ov_comm_amt') AS hico_ov_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_wht_rate') AS hico_wht_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hico_wht_amt') AS hico_wht_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hico_ov_type') AS hico_ov_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'lms_hrchy_inv_comm_ov'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
