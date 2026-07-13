-- source: COP.tq_crm.tqc_agents_to_load  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNTCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCOUNTCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'accountcode')) AS accountcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNTTYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCOUNTTYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accounttype')) AS accounttype,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCOUNTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCOUNTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'accountname')) AS accountname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENTADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENTADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'agentaddress1')) AS agentaddress1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENTADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENTADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'agentaddress2')) AS agentaddress2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CITYTOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CITYTOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'citytowncode')) AS citytowncode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber')) AS idnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONTACTPERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONTACTPERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'contactperson')) AS contactperson,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONENO'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHONENO'), JSONExtractString(if(op = 'd', before_data, after_data), 'phoneno')) AS phoneno,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAXNUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'faxnumber')) AS faxnumber,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAILADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAILADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'emailaddress')) AS emailaddress,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOININGDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOININGDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'joiningdate')) AS joiningdate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOTALBALANCE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TOTALBALANCE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'totalbalance')) AS totalbalance,
  if(JSONHas(if(op = 'd', before_data, after_data), 'POSTEDON'), JSONExtractString(if(op = 'd', before_data, after_data), 'POSTEDON'), JSONExtractString(if(op = 'd', before_data, after_data), 'postedon')) AS postedon,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOADED'), JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')) AS loaded,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GIS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GIS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_agn_code')) AS gis_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATEDBY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATEDBY'), JSONExtractString(if(op = 'd', before_data, after_data), 'createdby')) AS createdby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agents_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
