-- source: GIB.tq_gis.gin_frstamt_sch_cft  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtcft_code') AS frstamtcft_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtcft_pol_batch_no') AS frstamtcft_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtcft_fst_amt') AS frstamtcft_fst_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtcft_perc') AS frstamtcft_perc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_cft'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
