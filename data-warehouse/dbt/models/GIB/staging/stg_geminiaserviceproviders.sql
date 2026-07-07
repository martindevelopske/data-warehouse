-- source: GIB.tq_gis.geminiaserviceproviders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sptype')   AS sptype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdr') AS physicaladdr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdr') AS postaladdr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'towncode') AS towncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprphone') AS sprphone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprfax')   AS sprfax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spremail') AS spremail,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinno')    AS pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vatno')    AS vatno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaserviceproviders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
