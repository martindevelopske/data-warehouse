-- source: GIB.tq_gis.gin_bank_charges  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_code')  AS bcr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_bnk_code') AS bcr_bnk_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bcr_rate')  AS bcr_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_from') AS bcr_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_date_to') AS bcr_date_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcr_rate_type') AS bcr_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_bank_charges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
