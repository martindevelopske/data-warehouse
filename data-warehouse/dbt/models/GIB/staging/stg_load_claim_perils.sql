-- source: GIB.tq_gis.load_claim_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'reference_clm') AS reference_clm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl_int_res') AS prl_int_res,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl_paid_td') AS prl_paid_td,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl_rev_res') AS prl_rev_res,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prl')       AS prl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'load_claim_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
