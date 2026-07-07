-- source: GIB.tq_gis.fms_trncbgl_180124  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_no')    AS tcg_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_tcb_no') AS tcg_tcb_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_tcb_vcb_no') AS tcg_tcb_vcb_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_tcb_vcb_btc_prd_period') AS tcg_tcb_vcb_btc_prd_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_tcb_vcb_btc_prd_brh_code') AS tcg_tcb_vcb_btc_prd_brh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_tcb_vcb_btc_prd_yer_year') AS tcg_tcb_vcb_btc_prd_yer_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_tcb_vcb_btc_no') AS tcg_tcb_vcb_btc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_side') AS tcg_side,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_bcamt') AS tcg_bcamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_fcamt') AS tcg_fcamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_narrative') AS tcg_narrative,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_crt_acc_number') AS tcg_crt_acc_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_crt_acc_org_code') AS tcg_crt_acc_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_crt_brh_code') AS tcg_crt_brh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_tcb_ccb_code') AS tcg_tcb_ccb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_esc_code') AS tcg_esc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tcg_auto_apportion') AS tcg_auto_apportion,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_div_code') AS tcg_div_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_sbu_code') AS tcg_sbu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_location_code') AS tcg_location_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_prod_code') AS tcg_prod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_prod_source') AS tcg_prod_source,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcg_itfc_ref3') AS tcg_itfc_ref3,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fms_trncbgl_180124'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
