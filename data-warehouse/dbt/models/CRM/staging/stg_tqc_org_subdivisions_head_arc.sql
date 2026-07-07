-- source: CRM.tq_crm.tqc_org_subdivisions_head_arc  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'odh_code')  AS odh_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odh_osd_code') AS odh_osd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'odh_osd_div_head_agn_code') AS odh_osd_div_head_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odh_wef_date') AS odh_wef_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'odh_wet_date') AS odh_wet_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_org_subdivisions_head_arc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
