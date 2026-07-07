-- source: CRM.tq_crm.tqc_sale_points  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsp_code')  AS tsp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_name') AS tsp_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_location') AS tsp_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_contact_person') AS tsp_contact_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_address') AS tsp_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_tel_no') AS tsp_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_status') AS tsp_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsp_agn_code') AS tsp_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sale_points'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
