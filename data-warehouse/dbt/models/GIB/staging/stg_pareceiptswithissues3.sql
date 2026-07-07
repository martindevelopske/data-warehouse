-- source: GIB.tq_gis.pareceiptswithissues3  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'datereceipted') AS datereceipted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nameofclient') AS nameofclient,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amtpd')     AS amtpd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'remarks')  AS remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policydetails') AS policydetails,
  JSONExtractString(if(op = 'd', before_data, after_data), 'multipaymentamt') AS multipaymentamt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sorted')   AS sorted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'issue')    AS issue,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batchno')   AS batchno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loadingerror') AS loadingerror,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wrongbatchno') AS wrongbatchno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pareceiptswithissues3'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
