-- source: GIB.tq_gis.gin_policy_risk_pool_reg_fr2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_code') AS poorg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_prprd_code') AS poorg_prprd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_pr_code') AS poorg_pr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rskrg_code') AS poorg_rskrg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_scrpr_code') AS poorg_scrpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_rate') AS poorg_rein_pool_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_ipu_code') AS poorg_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_scl_code') AS poorg_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_covt_code') AS poorg_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_pol_batch_no') AS poorg_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_amt') AS poorg_rein_pool_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_comm_rate') AS poorg_rein_pool_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_vat_rate') AS poorg_rein_pool_vat_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_comm_amt') AS poorg_rein_pool_comm_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_rein_pool_vat_amt') AS poorg_rein_pool_vat_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_ggt_tran_no') AS poorg_ggt_tran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_uwyr') AS poorg_uwyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poorg_pol_ren_endos_no') AS poorg_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'poorg_date') AS poorg_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_risk_trt_own_ret_amt') AS poorg_risk_trt_own_ret_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_pta_code') AS poorg_pta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_os_claim_amt') AS poorg_os_claim_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_paid_claim_amt') AS poorg_paid_claim_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_pool_net_amt') AS poorg_pool_net_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_prrd_code') AS poorg_prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'poorg_pool_si') AS poorg_pool_si,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_risk_pool_reg_fr2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
