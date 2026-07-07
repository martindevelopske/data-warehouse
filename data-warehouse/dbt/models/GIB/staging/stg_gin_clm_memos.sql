-- source: GIB.tq_gis.gin_clm_memos  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemo_code') AS clmemo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_date') AS clmemo_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_cmb_claim_no') AS clmemo_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_subject') AS clmemo_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemo_reg_clmt_code') AS clmemo_reg_clmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_your_claim_no') AS clmemo_your_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_claimant_type') AS clmemo_claimant_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_claimant') AS clmemo_claimant,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_address') AS clmemo_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_comments') AS clmemo_comments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clmemo_comem_code') AS clmemo_comem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_appl_lvl') AS clmemo_appl_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_authorized') AS clmemo_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_pol_policy_no') AS clmemo_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_cc_list') AS clmemo_cc_list,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clmemo_pol_batch_no') AS clmemo_pol_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_memos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
