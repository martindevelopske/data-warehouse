-- source: GIB.tq_gis.gin_clm_corr_activities  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_cmb_claim_no') AS ca_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_cor_code') AS ca_cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_wef')   AS ca_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_wet')   AS ca_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_cra_code') AS ca_cra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_fee')    AS ca_fee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_pay_date') AS ca_pay_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_apco_code') AS ca_apco_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_cac_code') AS ca_cac_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_appointment_remarks') AS ca_appointment_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_actual_completion_date') AS ca_actual_completion_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_completion_remarks') AS ca_completion_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_appointed_by') AS ca_appointed_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_per_code') AS ca_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_send_msg_default') AS ca_send_msg_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_send_email_default') AS ca_send_email_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_sms')   AS ca_sms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_email') AS ca_email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_code')   AS ca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_clmp_code') AS ca_clmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_prel_actual_date') AS ca_prel_actual_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_prel_due_date') AS ca_prel_due_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_garage') AS ca_garage,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_offer_date') AS ca_offer_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ca_main_per_code') AS ca_main_per_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_liab_admited') AS ca_liab_admited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_liab_cond') AS ca_liab_cond,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_liab_adm_date') AS ca_liab_adm_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_activity_status') AS ca_activity_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ca_coverage_area') AS ca_coverage_area,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_clm_corr_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
