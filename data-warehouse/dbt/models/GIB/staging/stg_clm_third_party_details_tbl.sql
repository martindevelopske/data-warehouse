-- source: GIB.tq_gis.clm_third_party_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastfirstname') AS lastfirstname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin')      AS pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idno')     AS idno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passport') AS passport,
  JSONExtractString(if(op = 'd', before_data, after_data), 'descinjury') AS descinjury,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_third_party_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
