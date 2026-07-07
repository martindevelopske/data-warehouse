-- source: GIB.tq_gis.gin_policy_renewals  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_code') AS pren_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_pol_batch_no') AS pren_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_pol_policy_no') AS pren_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_make_up') AS pren_make_up,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_agnt_code') AS pren_agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_prp_code') AS pren_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_pro_code') AS pren_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_renewal_date') AS pren_renewal_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_fap_premium') AS pren_fap_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_uw_status') AS pren_uw_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_notice_no') AS pren_notice_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_notice_status') AS pren_notice_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_trans_date') AS pren_trans_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_prepare_by') AS pren_prepare_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_agnt_sht_desc') AS pren_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_sum_insured') AS pren_sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pren_uw_yr') AS pren_uw_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_notice_updt_by') AS pren_notice_updt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_notice_updt') AS pren_notice_updt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_status') AS pren_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_print_status') AS pren_print_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pren_made_up') AS pren_made_up,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_renewals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
