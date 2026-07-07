-- source: GIB.tq_gis.gin_frstamt_sch_pc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpc_code') AS frstamtpc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpc_pol_batch_no') AS frstamtpc_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'frstamtpc_fst_amt') AS frstamtpc_fst_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpc_perc') AS frstamtpc_perc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtpc_ipu_code') AS frstamtpc_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_pc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
