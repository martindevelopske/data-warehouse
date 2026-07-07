-- source: GIB.tq_gis.gin_fms_trngl_deleted  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_no')    AS tgl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_vgl_btc_prd_period') AS tgl_vgl_btc_prd_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_vgl_btc_prd_brh_code') AS tgl_vgl_btc_prd_brh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_vgl_btc_prd_yer_year') AS tgl_vgl_btc_prd_yer_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_vgl_btc_no') AS tgl_vgl_btc_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_vgl_no') AS tgl_vgl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_narrative') AS tgl_narrative,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_bcamt') AS tgl_bcamt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_fcamt') AS tgl_fcamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_side') AS tgl_side,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_crt_acc_number') AS tgl_crt_acc_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_crt_acc_org_code') AS tgl_crt_acc_org_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_crt_brh_code') AS tgl_crt_brh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_ccb_code') AS tgl_ccb_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_chq_no') AS tgl_chq_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_itfc_ref3') AS tgl_itfc_ref3,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_esc_code') AS tgl_esc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_auto_apportion') AS tgl_auto_apportion,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_div_code') AS tgl_div_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_sbu_code') AS tgl_sbu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_location_code') AS tgl_location_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_prod_code') AS tgl_prod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tgl_prod_source') AS tgl_prod_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_payee') AS tgl_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tgl_gis_reposted') AS tgl_gis_reposted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fms_trngl_deleted'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
