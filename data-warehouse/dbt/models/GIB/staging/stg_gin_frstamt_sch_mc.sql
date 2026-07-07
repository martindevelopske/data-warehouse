-- source: GIB.tq_gis.gin_frstamt_sch_mc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtmc_code') AS frstamtmc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtmc_pol_batch_no') AS frstamtmc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_od_amt') AS frstamtmc_od_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_tft_amt') AS frstamtmc_tft_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_dryn_amt') AS frstamtmc_dryn_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_drlcn_amt') AS frstamtmc_drlcn_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_vlnty_amt') AS frstamtmc_vlnty_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtmc_cmplsry_amt') AS frstamtmc_cmplsry_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtmc_polin_code') AS frstamtmc_polin_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_mc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
