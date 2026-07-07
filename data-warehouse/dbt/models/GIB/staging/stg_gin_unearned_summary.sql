-- source: GIB.tq_gis.gin_unearned_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_code') AS usum_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_utrans_code') AS usum_utrans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_scl_code') AS usum_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_brn_code') AS usum_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_cur_code') AS usum_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_gross_prem') AS usum_gross_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_gross_comm') AS usum_gross_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_mand_prem') AS usum_mand_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_mand_comm') AS usum_mand_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_quota_prem') AS usum_quota_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_quota_comm') AS usum_quota_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_fstsup_prem') AS usum_fstsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_fstsup_comm') AS usum_fstsup_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_secsup_prem') AS usum_secsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_secsup_comm') AS usum_secsup_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_facre_prem') AS usum_facre_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_facre_comm') AS usum_facre_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_facob_prem') AS usum_facob_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_facob_comm') AS usum_facob_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_pool_prem') AS usum_pool_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_pool_comm') AS usum_pool_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_prev_usum_code') AS usum_prev_usum_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_unearned_prem') AS usum_unearned_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_unearned_com') AS usum_unearned_com,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_cur_rate') AS usum_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usum_net_com') AS usum_net_com,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_unearned_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
