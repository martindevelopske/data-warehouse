-- source: GIB.tq_gis.gin_ggt_duplicates_del  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_doc_ref') AS ggt_doc_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_trans_no') AS ggt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_pol_policy_no') AS ggt_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_cmb_claim_no') AS ggt_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_pro_code') AS ggt_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_pol_batch_no') AS ggt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_pro_sht_desc') AS ggt_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_btr_trans_code') AS ggt_btr_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_done_by') AS ggt_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_done_date') AS ggt_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_client_policy_number') AS ggt_client_policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_uw_clm_tran') AS ggt_uw_clm_tran,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_trans_date') AS ggt_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_trans_authorised') AS ggt_trans_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_trans_authorised_by') AS ggt_trans_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_trans_authorise_date') AS ggt_trans_authorise_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_old_tran_no') AS ggt_old_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_effective_date') AS ggt_effective_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_risk_grp_code') AS ggt_risk_grp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_sch_status') AS ggt_sch_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_sch_auth_by') AS ggt_sch_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_sch_status_dt') AS ggt_sch_status_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_edp_checked') AS ggt_edp_checked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_edp_checked_by') AS ggt_edp_checked_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_edp_check_dt') AS ggt_edp_check_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggt_other_sys_ref') AS ggt_other_sys_ref,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggt_rcc_code') AS ggt_rcc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ggt_duplicates_del'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
