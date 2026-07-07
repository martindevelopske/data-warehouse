-- source: GIB.tq_gis.gin_clnt_policy_grp_trans  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpolt_code') AS cgpolt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_drcr_no') AS cgpolt_drcr_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_remarks') AS cgpolt_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpolt_cpolg_code') AS cgpolt_cpolg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_wef_date') AS cgpolt_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_wet_date') AS cgpolt_wet_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_authorised') AS cgpolt_authorised,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_authorised_by') AS cgpolt_authorised_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cgpolt_authorised_date') AS cgpolt_authorised_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clnt_policy_grp_trans'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
