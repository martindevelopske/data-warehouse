-- source: GIB.tq_gis.pacleanuppolicies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transdate') AS transdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prodscht') AS prodscht,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trantype') AS trantype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policystatus') AS policystatus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currentstatus') AS currentstatus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'payfreq')  AS payfreq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'preparedby') AS preparedby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pacleanuppolicies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
