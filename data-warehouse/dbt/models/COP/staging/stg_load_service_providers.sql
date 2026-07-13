-- source: COP.tq_crm.load_service_providers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROVIDERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROVIDERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'providername')) AS providername,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber')) AS idnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHYSICALADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHYSICALADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'physicaladdress')) AS physicaladdress,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTALADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTALADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'postaladdress')) AS postaladdress,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'towncode')) AS towncode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprphone')) AS sprphone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRFAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRFAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprfaxnumber')) AS sprfaxnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPREMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPREMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'spremail')) AS spremail,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_service_providers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
