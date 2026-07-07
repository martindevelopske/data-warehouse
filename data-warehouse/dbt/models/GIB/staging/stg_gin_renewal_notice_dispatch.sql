-- source: GIB.tq_gis.gin_renewal_notice_dispatch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grnd_code') AS grnd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_policy_no') AS grnd_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grnd_pol_batch_no') AS grnd_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_prp_code') AS grnd_pol_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_agn_code') AS grnd_pol_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_date_prepared') AS grnd_date_prepared,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_status_sent') AS grnd_status_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_prp_type') AS grnd_prp_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_prepared_by') AS grnd_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_pro_code') AS grnd_pol_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_brn_code') AS grnd_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_cur_code') AS grnd_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_wef') AS grnd_pol_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_wet') AS grnd_pol_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_prp_email') AS grnd_prp_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_agn_email') AS grnd_agn_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_pol_renewal_dt') AS grnd_pol_renewal_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grnd_pol_si_amnt') AS grnd_pol_si_amnt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_act_code') AS grnd_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_made_ready') AS grnd_made_ready,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_batch_name') AS grnd_batch_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_is_batch') AS grnd_is_batch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_comments') AS grnd_comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_created_date') AS grnd_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_scheduled_date') AS grnd_scheduled_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_status') AS grnd_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grnd_modified_date') AS grnd_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_renewal_notice_dispatch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
