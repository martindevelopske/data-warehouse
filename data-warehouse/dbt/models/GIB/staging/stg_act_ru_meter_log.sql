-- source: GIB.tq_gis.act_ru_meter_log  topic: GIB_tq_gis_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'id_'))      AS id_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'name_'))    AS name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REPORTER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'REPORTER_'), JSONExtractString(if(op = 'd', before_data, after_data), 'reporter_')) AS reporter_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'VALUE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'value_'))    AS value_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TIMESTAMP_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TIMESTAMP_'), JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_')) AS timestamp_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MILLISECONDS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MILLISECONDS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'milliseconds_')) AS milliseconds_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE lower(source_table) = 'act_ru_meter_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
