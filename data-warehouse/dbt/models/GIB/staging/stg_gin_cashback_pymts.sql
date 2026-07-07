-- source: GIB.tq_gis.gin_cashback_pymts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_code') AS cashp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_date') AS cashp_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_policy_no') AS cashp_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_batch_no') AS cashp_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_agnt_agent_code') AS cashp_agnt_agent_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_prp_code') AS cashp_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_brn_code') AS cashp_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_cur_code') AS cashp_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_pro_code') AS cashp_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_tot_endos_diff_amt') AS cashp_tot_endos_diff_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_tot_fap') AS cashp_tot_fap,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_cashback_rate') AS cashp_cashback_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_cashback_amt') AS cashp_cashback_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_authorized') AS cashp_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_authorized_date') AS cashp_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_authorized_by') AS cashp_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_paid') AS cashp_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_withdrawn') AS cashp_withdrawn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_withdrawn_date') AS cashp_withdrawn_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_withdrawn_by') AS cashp_withdrawn_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_checked') AS cashp_checked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_drcr_no') AS cashp_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_payee') AS cashp_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cashp_parent_code') AS cashp_parent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cashp_prepared') AS cashp_prepared,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cashback_pymts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
