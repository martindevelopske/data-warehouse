-- source: GIB.tq_gis.claims_data_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'classcode') AS classcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehregnumber') AS vehregnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chassisnumber') AS chassisnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'enginenumber') AS enginenumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimtype') AS claimtype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'incidentdatetime') AS incidentdatetime,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eventseries') AS eventseries,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eventdate') AS eventdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'causeofclaim') AS causeofclaim,
  JSONExtractString(if(op = 'd', before_data, after_data), 'location') AS location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'financingcompany') AS financingcompany,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amountfinanced') AS amountfinanced,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdress') AS physicaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredtelephone') AS insuredtelephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredid') AS insuredid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredname') AS insuredname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredpinno') AS insuredpinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insuredemail') AS insuredemail,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicleregno') AS vehicleregno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_data_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
