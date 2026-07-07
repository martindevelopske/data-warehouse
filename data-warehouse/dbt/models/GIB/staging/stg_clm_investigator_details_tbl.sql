-- source: GIB.tq_gis.clm_investigator_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invesigatorname') AS invesigatorname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assessorverdict') AS assessorverdict,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assessortype') AS assessortype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'invteleno') AS invteleno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'companyname') AS companyname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pin')      AS pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'teleno')   AS teleno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_investigator_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
