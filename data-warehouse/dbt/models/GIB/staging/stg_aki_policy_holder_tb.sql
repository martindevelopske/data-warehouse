-- source: GIB.tq_gis.aki_policy_holder_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'firstname') AS firstname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'middlename') AS middlename,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastname') AS lastname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pinno')    AS pinno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'companyregistrationno') AS companyregistrationno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'driverlicenseno') AS driverlicenseno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'registrationdate') AS registrationdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'licensingdate') AS licensingdate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'town')     AS town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'street')   AS street,
  JSONExtractString(if(op = 'd', before_data, after_data), 'district') AS district,
  JSONExtractString(if(op = 'd', before_data, after_data), 'province') AS province,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hometelephoneno') AS hometelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'officetelephoneno') AS officetelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mobiletelephoneno') AS mobiletelephoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'privateemailaddress') AS privateemailaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'officeemailaddress') AS officeemailaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'persontypeindicator') AS persontypeindicator,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nationalidno') AS nationalidno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportno') AS passportno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dateofbirth') AS dateofbirth,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_policy_holder_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
