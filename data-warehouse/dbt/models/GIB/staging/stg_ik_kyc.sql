-- source: GIB.tq_gis.ik_kyc  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'srce_sys') AS srce_sys,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srce_code') AS srce_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sht_desc') AS sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srcetyp')  AS srcetyp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinno')    AS pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpayno')   AS mpayno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpaysprovider') AS mpaysprovider,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpayspreg') AS mpayspreg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smsno')    AS smsno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bankac')   AS bankac,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bank')     AS bank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'branch')   AS branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'ik_kyc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
