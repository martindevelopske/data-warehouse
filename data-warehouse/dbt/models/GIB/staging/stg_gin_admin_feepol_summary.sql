-- source: GIB.tq_gis.gin_admin_feepol_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_code') AS afps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_adf_code') AS afps_adf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afps_pol_policy_no') AS afps_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_share_amt') AS afps_share_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_share_balance') AS afps_share_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_adp_code') AS afps_adp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_rde_code') AS afps_rde_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afps_cancelled') AS afps_cancelled,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afps_rct_no') AS afps_rct_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_admin_feepol_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
