-- source: COP.tq_crm.tqc_sale_points  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsp_code')) AS tsp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_name')) AS tsp_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_location')) AS tsp_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_CONTACT_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_contact_person')) AS tsp_contact_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_address')) AS tsp_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_tel_no')) AS tsp_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSP_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsp_status')) AS tsp_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsp_agn_code')) AS tsp_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sale_points'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
