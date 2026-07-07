-- source: CRM.tq_crm.tqc_org_division_levels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'odl_code') AS odl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'odl_dlt_code') AS odl_dlt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odl_desc') AS odl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'odl_ranking') AS odl_ranking,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odl_type') AS odl_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odl_allocate') AS odl_allocate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odl_receive_props') AS odl_receive_props,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_division_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
