-- source: COP.tq_crm.load_countries2  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'description')) AS description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COUNTRYNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'COUNTRYNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'countryname')) AS countryname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'NATIONALITY'), JSONExtractString(if(op = 'd', before_data, after_data), 'nationality')) AS nationality,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHEGEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHEGEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'schegen')) AS schegen,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BASECURRENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'BASECURRENCY'), JSONExtractString(if(op = 'd', before_data, after_data), 'basecurrency')) AS basecurrency,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_countries2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
