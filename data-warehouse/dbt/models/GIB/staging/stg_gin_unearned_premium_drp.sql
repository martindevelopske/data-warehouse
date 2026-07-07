-- source: GIB.tq_gis.gin_unearned_premium_drp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_code')   AS up_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_pol_batch_no') AS up_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_pol_policy_no') AS up_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_pro_code') AS up_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_brn_code') AS up_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_agn_code') AS up_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_month')  AS up_month,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_year')   AS up_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_earned_mnths_days') AS up_earned_mnths_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_mnths_days') AS up_unearned_mnths_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_prem') AS up_unearned_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_posted_by') AS up_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_posted_date') AS up_posted_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_posted') AS up_posted,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_post_batch_no') AS up_post_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_date')  AS up_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_post_amnt') AS up_post_amnt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_facrein') AS up_unearned_facrein,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_coin') AS up_unearned_coin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_normal') AS up_unearned_normal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_treaty_amt') AS up_unearned_treaty_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_unearned_facout_amt') AS up_unearned_facout_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_policy_cover_from') AS up_policy_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_policy_cover_to') AS up_policy_cover_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_days_moths') AS up_days_moths,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_endorse_diff_amt') AS up_endorse_diff_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'up_ipu_code') AS up_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'up_property_id') AS up_property_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_unearned_premium_drp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
