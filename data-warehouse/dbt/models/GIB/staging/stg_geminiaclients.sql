-- source: GIB.tq_gis.geminiaclients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientcode') AS clientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientname') AS clientname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clienttype') AS clienttype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'genderid') AS genderid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'registrationno') AS registrationno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportno') AS passportno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinno')    AS pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smsno')    AS smsno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'title')    AS title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdr') AS physicaladdr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'creditallowed') AS creditallowed,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'creditlimit') AS creditlimit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdr') AS postaladdr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postalcode') AS postalcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branchname') AS branchname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntcode')  AS clntcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'commmode') AS commmode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paymentmode') AS paymentmode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'incorporation') AS incorporation,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'geminiaclients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
