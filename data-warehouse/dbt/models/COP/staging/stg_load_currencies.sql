-- source: COP.tq_crm.load_currencies  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CURRENCYSYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CURRENCYSYMBOL'), JSONExtractString(if(op = 'd', before_data, after_data), 'currencysymbol')) AS currencysymbol,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CURRENCYNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CURRENCYNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'currencyname')) AS currencyname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROUNDOFF'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROUNDOFF'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'roundoff')) AS roundoff,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_currencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
