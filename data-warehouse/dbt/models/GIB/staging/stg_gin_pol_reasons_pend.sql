-- source: GIB.tq_gis.gin_pol_reasons_pend  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prfp_code') AS prfp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prfp_prs_code') AS prfp_prs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prfp_pol_batch_no') AS prfp_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_pol_ren_endos_no') AS prfp_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_desc') AS prfp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_trans_lvl') AS prfp_trans_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_cmb_claim_no') AS prfp_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prfp_vlt_code') AS prfp_vlt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_reason_status') AS prfp_reason_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prfp_done_date') AS prfp_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_reasons_pend'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
