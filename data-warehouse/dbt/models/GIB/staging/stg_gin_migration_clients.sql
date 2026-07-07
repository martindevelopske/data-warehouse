-- source: GIB.tq_gis.gin_migration_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmc_acc_no') AS gmc_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmc_branch') AS gmc_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmc_client_name') AS gmc_client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmc_type') AS gmc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_open_cash') AS gmc_open_cash,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_030_days') AS gmc_030_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_3160_days') AS gmc_3160_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_6190_days') AS gmc_6190_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_91180_days') AS gmc_91180_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_181365_days') AS gmc_181365_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_over365_days') AS gmc_over365_days,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gmc_balance') AS gmc_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gmc_acc_migrated') AS gmc_acc_migrated,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_migration_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
