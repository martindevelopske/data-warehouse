-- source: GIB.tq_gis.leave_balance_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'payroll_no') AS payroll_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff')    AS staff,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'opening_balances') AS opening_balances,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'leave_balance_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
