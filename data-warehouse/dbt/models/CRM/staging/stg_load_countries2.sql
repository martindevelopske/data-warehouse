-- source: CRM.tq_crm.load_countries2  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'countryname') AS countryname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nationality') AS nationality,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schegen')  AS schegen,
  JSONExtractString(if(op = 'd', before_data, after_data), 'basecurrency') AS basecurrency,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_countries2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
