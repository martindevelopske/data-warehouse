-- source: GIB.tq_gis.gin_temp_balances  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'brn_code') AS brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_num')  AS acc_num,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thirty_days') AS thirty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sixty_days') AS sixty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ninety_days') AS ninety_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'over_ninety_days') AS over_ninety_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'total')     AS total,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
