-- source: GIB.tq_gis.tex_claims  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_code')  AS clm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_agent_code') AS clm_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_authorised') AS clm_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_booked_date') AS clm_booked_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_cause_of_loss') AS clm_cause_of_loss,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_claim_date') AS clm_claim_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_claim_no') AS clm_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_claim_status') AS clm_claim_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmb_insured_code') AS cmb_insured_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_cur_symbol') AS clm_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_cur_code') AS clm_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_location') AS clm_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_loss_date_time') AS clm_loss_date_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_loss_desc') AS clm_loss_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_pol_code') AS clm_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_pol_policy_no') AS clm_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_ipu_code') AS clm_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_rejected') AS clm_rejected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_claim_remarks') AS clm_claim_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_risk_id') AS clm_risk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clm_scl_code') AS clm_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_claims'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
