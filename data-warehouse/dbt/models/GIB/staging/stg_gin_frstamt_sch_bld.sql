-- source: GIB.tq_gis.gin_frstamt_sch_bld  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtbld_code') AS frstamtbld_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtbld_pol_batch_no') AS frstamtbld_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtbld_sbst_amt') AS frstamtbld_sbst_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtbld_polin_code') AS frstamtbld_polin_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamtbld_ipu_code') AS frstamtbld_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_bld'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
