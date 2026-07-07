-- source: GIB.tq_gis.gin_rev_acc_prod_target  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rapt_code') AS rapt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rapt_amount') AS rapt_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rapt_agn_code') AS rapt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rapt_rptb_code') AS rapt_rptb_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rev_acc_prod_target'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
