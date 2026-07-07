-- source: GIB.tq_gis.fms_trncb_180124  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_no')    AS tcb_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_vcb_no') AS tcb_vcb_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_vcb_btc_prd_period') AS tcb_vcb_btc_prd_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_vcb_btc_prd_brh_code') AS tcb_vcb_btc_prd_brh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_vcb_btc_prd_yer_year') AS tcb_vcb_btc_prd_yer_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_vcb_btc_no') AS tcb_vcb_btc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_bct_code') AS tcb_bct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_type') AS tcb_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_side') AS tcb_side,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_fcamt') AS tcb_fcamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_bcamt') AS tcb_bcamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_narrative') AS tcb_narrative,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_currate') AS tcb_currate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_chq_no') AS tcb_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_chq_dt') AS tcb_chq_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_crt_brh_code') AS tcb_crt_brh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_payee') AS tcb_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_div_code') AS tcb_div_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_esc_code') AS tcb_esc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_reconciled') AS tcb_reconciled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcb_recon_type') AS tcb_recon_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_bst_no') AS tcb_bst_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_recon_batch') AS tcb_recon_batch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcb_itfc_ref3') AS tcb_itfc_ref3,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fms_trncb_180124'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
