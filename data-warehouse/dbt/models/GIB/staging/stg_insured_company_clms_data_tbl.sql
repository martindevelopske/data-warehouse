-- source: GIB.tq_gis.insured_company_clms_data_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastnameothernames') AS lastnameothernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'street')   AS street,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hometelephoneno') AS hometelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'officetelephoneno') AS officetelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobiletelephoneno') AS mobiletelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'privateemailaddress') AS privateemailaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinnumber') AS pinnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passpornumber') AS passpornumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicleregno') AS vehicleregno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'insured_company_clms_data_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
