-- source: GIB.tq_gis.gin_xol_participations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_code') AS xpart_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_cede_rate') AS xpart_cede_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_si_amt_pcur') AS xpart_si_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_si_amt_tcur') AS xpart_si_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_comm_amt_pcur') AS xpart_comm_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_comm_amt_tcur') AS xpart_comm_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_prem_amt_pcur') AS xpart_prem_amt_pcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_prem_amt_tcur') AS xpart_prem_amt_tcur,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_xols_code') AS xpart_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_agnt_agent_code') AS xpart_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_agnt_sht_desc') AS xpart_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_prxrd_code') AS xpart_prxrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_xas_code') AS xpart_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_pol_cur_code') AS xpart_pol_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_pol_cur_symbol') AS xpart_pol_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_uwyr') AS xpart_uwyr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_pol_batch_no') AS xpart_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_pol_policy_no') AS xpart_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_pol_ren_endos_no') AS xpart_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_ipu_code') AS xpart_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_fiscal_year') AS xpart_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_scl_code') AS xpart_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_ggt_tran_no') AS xpart_ggt_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_tran_type') AS xpart_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_prrd_code') AS xpart_prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_prev_cede_rate') AS xpart_prev_cede_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_xolp_code') AS xpart_xolp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xpart_trt_prem_tax_pcur') AS xpart_trt_prem_tax_pcur,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_trpa_rei_prem_taxable') AS xpart_trpa_rei_prem_taxable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xpart_acc_posted') AS xpart_acc_posted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_participations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
