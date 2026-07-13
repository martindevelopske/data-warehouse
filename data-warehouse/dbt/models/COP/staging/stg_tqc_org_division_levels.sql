-- source: COP.tq_crm.tqc_org_division_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odl_code')) AS odl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ODL_DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'odl_dlt_code')) AS odl_dlt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'odl_desc')) AS odl_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_RANKING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ODL_RANKING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'odl_ranking')) AS odl_ranking,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odl_type')) AS odl_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_ALLOCATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODL_ALLOCATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'odl_allocate')) AS odl_allocate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ODL_RECEIVE_PROPS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ODL_RECEIVE_PROPS'), JSONExtractString(if(op = 'd', before_data, after_data), 'odl_receive_props')) AS odl_receive_props,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_division_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
