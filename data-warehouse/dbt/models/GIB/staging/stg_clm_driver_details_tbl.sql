-- source: GIB.tq_gis.clm_driver_details_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimnumber') AS claimnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policynumber') AS policynumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehiclereg') AS vehiclereg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'firstmiddlelastname') AS firstmiddlelastname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'othernames') AS othernames,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telephone') AS telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinnumber') AS pinnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'licensenumber') AS licensenumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dateofbirth') AS dateofbirth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'datefirstlicensed') AS datefirstlicensed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportnumber') AS passportnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'currentphysicaladdress') AS currentphysicaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hometelephoneno') AS hometelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobiletelephoneno') AS mobiletelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'psvlicensenumber') AS psvlicensenumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emailaddress') AS emailaddress,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_driver_details_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
