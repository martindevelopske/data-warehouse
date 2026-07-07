-- source: GIB.tq_gis.gin_frstamt_sch_hsg  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamthsg_code') AS frstamthsg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamthsg_ad_amt') AS frstamthsg_ad_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamthsg_pol_batch_no') AS frstamthsg_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamthsg_polin_code') AS frstamthsg_polin_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'frstamthsg_ipu_code') AS frstamthsg_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_frstamt_sch_hsg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
