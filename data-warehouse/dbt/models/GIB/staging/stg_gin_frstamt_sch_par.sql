-- source: GIB.tq_gis.gin_frstamt_sch_par  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpar_code') AS frstamtpar_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpar_fst_amt') AS frstamtpar_fst_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpar_pol_batch_no') AS frstamtpar_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpar_ipu_code') AS frstamtpar_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_par'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
