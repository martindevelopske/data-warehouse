-- source: CRM.tq_crm.tqc_clients_to_load2  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientcode') AS clientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lastname') AS lastname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientaddress1') AS clientaddress1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clientaddress2') AS clientaddress2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'towncode') AS towncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone1')   AS phone1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sex')      AS sex,
  JSONExtractString(if(op = 'd', before_data, after_data), 'faxnumber') AS faxnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email')    AS email,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_clnt_code') AS gis_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'names')    AS names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'firstname') AS firstname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'middlename') AS middlename,
  JSONExtractString(if(op = 'd', before_data, after_data), 'title')    AS title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone2')   AS phone2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oldclientcode') AS oldclientcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dob')      AS dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occupation') AS occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'passportno') AS passportno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_type') AS clnt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_clients_to_load2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
