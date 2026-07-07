-- source: GIB.tq_gis.clm_thrd_party_lawyer_dtls_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lawyername') AS lawyername,
  JSONExtractString(if(op = 'd', before_data, after_data), 'companyname') AS companyname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telno')    AS telno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emailaddress') AS emailaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contactaddress') AS contactaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_thrd_party_lawyer_dtls_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
