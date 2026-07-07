-- source: CRM.tq_crm.tqc_agents_to_load  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountcode') AS accountcode,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accounttype') AS accounttype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accountname') AS accountname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentaddress1') AS agentaddress1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agentaddress2') AS agentaddress2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'citytowncode') AS citytowncode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idnumber') AS idnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contactperson') AS contactperson,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phoneno')  AS phoneno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'faxnumber') AS faxnumber,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emailaddress') AS emailaddress,
  JSONExtractString(if(op = 'd', before_data, after_data), 'joiningdate') AS joiningdate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'totalbalance') AS totalbalance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'postedon') AS postedon,
  JSONExtractString(if(op = 'd', before_data, after_data), 'loaded')   AS loaded,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_agn_code') AS gis_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'createdby') AS createdby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agents_to_load'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
