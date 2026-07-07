-- source: GIB.tq_gis.gin_travel_remmittance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_code')   AS tr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_rem_trans_no') AS tr_rem_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_date')  AS tr_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_prp_code') AS tr_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_pol_batch_no') AS tr_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_agn_code') AS tr_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_polc_cer_cert_no') AS tr_polc_cer_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_rct_no') AS tr_rct_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_cur_code') AS tr_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_pcur_code') AS tr_pcur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_gross_prem') AS tr_gross_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_agn_comm') AS tr_agn_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_vat_amt') AS tr_vat_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_net_prem') AS tr_net_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_rein_prem') AS tr_rein_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_own_comm') AS tr_own_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_own_prem') AS tr_own_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_rein_net_prem') AS tr_rein_net_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_prein_net_prem') AS tr_prein_net_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_actual_pymt_amt') AS tr_actual_pymt_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_checked') AS tr_checked,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_processed') AS tr_processed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_act_type') AS tr_act_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_pol_check_dt') AS tr_pol_check_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tr_pcur_rate') AS tr_pcur_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tr_full_prem_paid') AS tr_full_prem_paid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_travel_remmittance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
