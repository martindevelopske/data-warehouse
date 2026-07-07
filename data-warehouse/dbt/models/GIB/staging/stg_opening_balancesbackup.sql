-- source: GIB.tq_gis.opening_balancesbackup  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_no') AS account_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_name') AS account_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dr')        AS dr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cr')        AS cr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'org_code')  AS org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_year') AS acc_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'balance')   AS balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'account_period') AS account_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_brh')   AS acc_brh,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_div_code') AS acc_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'opb_sys_manual') AS opb_sys_manual,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'opening_balancesbackup'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
