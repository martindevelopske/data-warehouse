-- source: COP.tq_crm.tqc_clients_to_load  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clientcode')) AS clientcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LASTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LASTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'lastname')) AS lastname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'clientaddress1')) AS clientaddress1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'clientaddress2')) AS clientaddress2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'towncode')) AS towncode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHONE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'phone1')) AS phone1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEX'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEX'), JSONExtractString(if(op = 'd', before_data, after_data), 'sex')) AS sex,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'faxnumber')) AS faxnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'email')) AS email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GIS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GIS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_clnt_code')) AS gis_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'names')) AS names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'firstname')) AS firstname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MIDDLENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MIDDLENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'middlename')) AS middlename,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'title')) AS title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber')) AS idnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHONE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'phone2')) AS phone2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')) AS loaded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLIENTTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLIENTTYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clienttype')) AS clienttype,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clients_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
