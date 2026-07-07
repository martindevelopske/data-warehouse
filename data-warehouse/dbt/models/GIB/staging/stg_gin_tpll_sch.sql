-- source: GIB.tq_gis.gin_tpll_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpll_code') AS tpll_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpll_pol_batch_no') AS tpll_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpll_tpbi_amt') AS tpll_tpbi_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpll_tppd_amt') AS tpll_tppd_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpll_polin_code') AS tpll_polin_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tpll_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
