-- source: GIB.tq_gis.cfc_prem_after_olas  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcno')    AS cfcno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem')      AS prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'premcode') AS premcode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'policyno') AS policyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'recieve_month') AS recieve_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rc_for_month') AS rc_for_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'source')   AS source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aniv_month') AS aniv_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gisagent') AS gisagent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cfcagent') AS cfcagent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'confagent') AS confagent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'curr_status') AS curr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_date') AS receipt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sno')       AS sno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destiny')  AS destiny,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_agent') AS gis_agent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prem_code') AS prem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'load_status') AS load_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_prem_after_olas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
