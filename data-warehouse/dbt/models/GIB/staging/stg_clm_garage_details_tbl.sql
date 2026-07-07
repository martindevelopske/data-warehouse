-- source: GIB.tq_gis.clm_garage_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'companyname') AS companyname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assessorverdict') AS assessorverdict,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdress') AS physicaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinno')    AS pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vatno')    AS vatno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_garage_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
