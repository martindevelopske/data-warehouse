-- source: GIB.tq_gis.gin_debtors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_account_code') AS old_account_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'thirty_days') AS thirty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sixty_days') AS sixty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ninty_days') AS ninty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'over_ninty_days') AS over_ninty_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')   AS balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_account_code') AS new_account_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'currentamt') AS currentamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnname')  AS agnname,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_debtors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
