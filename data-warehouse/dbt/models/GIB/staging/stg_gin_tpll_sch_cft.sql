-- source: GIB.tq_gis.gin_tpll_sch_cft  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpllcft_code') AS tpllcft_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpllcft_pol_batch_no') AS tpllcft_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpllcft_tpbi_amt') AS tpllcft_tpbi_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpllcft_tppd_amt') AS tpllcft_tppd_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tpll_sch_cft'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
