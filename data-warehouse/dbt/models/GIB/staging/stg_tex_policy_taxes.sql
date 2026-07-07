-- source: GIB.tq_gis.tex_policy_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_pol_batch_no') AS ptx_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ptx_endos_diff_amt') AS ptx_endos_diff_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ptx_trac_trnt_code') AS ptx_trac_trnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_policy_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
