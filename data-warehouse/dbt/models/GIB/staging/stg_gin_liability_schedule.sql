-- source: GIB.tq_gis.gin_liability_schedule  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'lias_the_business') AS lias_the_business,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lias_one_prd_limit') AS lias_one_prd_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lias_one_acc_limit') AS lias_one_acc_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lias_the_premises') AS lias_the_premises,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lias_elvt_desc') AS lias_elvt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lias_ipu_code') AS lias_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_liability_schedule'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
