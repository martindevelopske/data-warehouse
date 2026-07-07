-- source: GIB.tq_gis.gin_clnt_policy_grp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpolg_code') AS cpolg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpolg_grp_pol_no') AS cpolg_grp_pol_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpolg_clnt_code') AS cpolg_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpolg_clna_code') AS cpolg_clna_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clnt_policy_grp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
