-- source: GIB.tq_gis.ict_sla  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'service')  AS service,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_wef') AS start_wef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wefyear')   AS wefyear,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'months')    AS months,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currency') AS currency,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'value')     AS value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'now_wet')  AS now_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_date') AS end_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vendor')   AS vendor,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ict_sla'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
