-- source: GIB.tq_gis.gin_clnt_pol_grp_trans_ends  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpte_code') AS cgpte_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpte_pol_batch_no') AS cgpte_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cgpte_cgpolt_code') AS cgpte_cgpolt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clnt_pol_grp_trans_ends'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
