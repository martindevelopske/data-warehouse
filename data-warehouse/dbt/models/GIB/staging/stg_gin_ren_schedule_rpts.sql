-- source: GIB.tq_gis.gin_ren_schedule_rpts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rschrt_pol_batch_no') AS rschrt_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_user') AS rschrt_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_uwscr') AS rschrt_uwscr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_report') AS rschrt_report,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_policy_no') AS rschrt_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rschrt_uwyr') AS rschrt_uwyr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_wef_dt') AS rschrt_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_wet_dt') AS rschrt_wet_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rschrt_pro_code') AS rschrt_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rschrt_renewal_dt') AS rschrt_renewal_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rschrt_prp_code') AS rschrt_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_schedule_rpts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
