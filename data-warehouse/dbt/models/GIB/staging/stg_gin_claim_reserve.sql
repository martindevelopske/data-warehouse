-- source: GIB.tq_gis.gin_claim_reserve  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_code')  AS clr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_sub_class') AS clr_sub_class,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_amount') AS clr_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_date') AS clr_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_loaded') AS clr_loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_username') AS clr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_type') AS clr_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_remarks') AS clr_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_uw_yr') AS clr_uw_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_claim_no') AS clr_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_prp_code') AS clr_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_loss_date') AS clr_loss_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_notification_dt') AS clr_notification_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_peril_code') AS clr_peril_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_peril_desc') AS clr_peril_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_loss_desc') AS clr_loss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_cur_symbol') AS clr_cur_symbol,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clr_cur_rate') AS clr_cur_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_policy_no') AS clr_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clr_old_policy_no') AS clr_old_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_reserve'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
