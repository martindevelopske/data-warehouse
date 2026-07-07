-- source: GIB.tq_gis.gin_web_renewals  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'webr_trans_id') AS webr_trans_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'webr_policy_no') AS webr_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'webr_pol_batch_no') AS webr_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'webr_ren_wef_dt') AS webr_ren_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'webr_ren_wet_dt') AS webr_ren_wet_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'web_ren_wet_dt') AS web_ren_wet_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_web_renewals'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
