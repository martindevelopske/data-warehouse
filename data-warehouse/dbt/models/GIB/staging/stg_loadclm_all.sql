-- source: GIB.tq_gis.loadclm_all  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_claimnumber') AS gin_claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_policynumber') AS gin_policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_classcode') AS gin_classcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_accidentlossdate') AS gin_accidentlossdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_intimationdate') AS gin_intimationdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_totalclaimoutsta') AS gin_totalclaimoutsta,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_payments') AS gin_payments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_salvages') AS gin_salvages,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_recoveries') AS gin_recoveries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_mandatory') AS gin_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_ownshare') AS gin_ownshare,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_quotashare') AS gin_quotashare,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_1stsurplus') AS gin_1stsurplus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_2ndsurplus') AS gin_2ndsurplus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_exolsurplus') AS gin_exolsurplus,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gin_facultative') AS gin_facultative,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch')   AS branch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gin_pk')    AS gin_pk,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'loadclm_all'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
