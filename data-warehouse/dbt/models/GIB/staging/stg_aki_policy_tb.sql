-- source: GIB.tq_gis.aki_policy_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'certificateno') AS certificateno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyendorsementno') AS policyendorsementno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredpinno') AS insuredpinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'typeofcover') AS typeofcover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'typeofcovercode') AS typeofcovercode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverstartdate') AS coverstartdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'coverenddate') AS coverenddate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'premiumamount') AS premiumamount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'defaultingflag') AS defaultingflag,
  JSONExtractString(if(op = 'd', before_data, after_data), 'channeltypepinno') AS channeltypepinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'channeltypecode') AS channeltypecode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policytype') AS policytype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product')  AS product,
  JSONExtractString(if(op = 'd', before_data, after_data), 'propertyid') AS propertyid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sclindstrcode') AS sclindstrcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scldesc')  AS scldesc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntpin')  AS clntpin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'certissuedate') AS certissuedate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_policy_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
