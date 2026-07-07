-- source: GIB.tq_gis.gin_accounts_balances  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abl_code')  AS abl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abl_act_code') AS abl_act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abl_balance') AS abl_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'abl_execution_time') AS abl_execution_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'abl_brn_code') AS abl_brn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_accounts_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
