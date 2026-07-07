-- source: GIB.tq_gis.gin_clnt_grp_policies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpol_code') AS cgpol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpol_cpolg_code') AS cgpol_cpolg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpol_grp_pol_no') AS cgpol_grp_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpol_pol_policy_no') AS cgpol_pol_policy_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clnt_grp_policies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
