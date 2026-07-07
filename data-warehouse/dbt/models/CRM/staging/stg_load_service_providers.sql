-- source: CRM.tq_crm.load_service_providers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'code')     AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'providername') AS providername,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdress') AS physicaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress') AS postaladdress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'towncode') AS towncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprphone') AS sprphone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprfaxnumber') AS sprfaxnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spremail') AS spremail,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'load_service_providers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
