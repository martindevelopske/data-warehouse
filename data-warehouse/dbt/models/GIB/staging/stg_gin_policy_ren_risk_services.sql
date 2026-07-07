-- source: GIB.tq_gis.gin_policy_ren_risk_services  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_code')  AS prs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_ipu_code') AS prs_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_pol_batch_no') AS prs_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_pol_policy_no') AS prs_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_pol_endors_no') AS prs_pol_endors_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_rss_code') AS prs_rss_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prs_rs_code') AS prs_rs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_status') AS prs_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prs_comments') AS prs_comments,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_ren_risk_services'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
