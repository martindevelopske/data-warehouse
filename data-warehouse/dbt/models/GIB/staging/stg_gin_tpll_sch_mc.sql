-- source: GIB.tq_gis.gin_tpll_sch_mc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpllmc_code') AS tpllmc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpllmc_pol_batch_no') AS tpllmc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpllmc_tpbi_amt') AS tpllmc_tpbi_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tpllmc_tppd_amt') AS tpllmc_tppd_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpllmc_ipu_code') AS tpllmc_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_tpll_sch_mc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
