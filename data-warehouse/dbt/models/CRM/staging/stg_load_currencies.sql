-- source: CRM.tq_crm.load_currencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'currencysymbol') AS currencysymbol,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currencyname') AS currencyname,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'roundoff')  AS roundoff,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
