-- source: GIB.tq_gis.gin_policy_exceptions  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_code')  AS gpe_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_gge_code') AS gpe_gge_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_pol_batch_no') AS gpe_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_pol_policy_no') AS gpe_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_exception_by') AS gpe_exception_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_authorised') AS gpe_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_authorised_by') AS gpe_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_authorised_date') AS gpe_authorised_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_ipu_code') AS gpe_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_trn_date') AS gpe_trn_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_tran_no') AS gpe_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_tran_type') AS gpe_tran_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_agnt_agent_code') AS gpe_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_agnt_sht_desc') AS gpe_agnt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_uw_decision') AS gpe_uw_decision,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_set_standard') AS gpe_set_standard,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_used_standard') AS gpe_used_standard,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_description') AS gpe_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_rei_code') AS gpe_rei_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_claim_no') AS gpe_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_clm_uw_lvl') AS gpe_clm_uw_lvl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_quot_code') AS gpe_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_sect_code') AS gpe_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpe_quot_no') AS gpe_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_mtran_no') AS gpe_mtran_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_acc_balance') AS gpe_acc_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpe_qr_code') AS gpe_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_policy_exceptions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
