-- source: GIB.tq_gis.gin_policy_risk_mem_benefits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_code') AS prmb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_med_code') AS prmb_med_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_ipu_code') AS prmb_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_pol_batch_no') AS prmb_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_unit_prem') AS prmb_unit_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_loading') AS prmb_loading,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prmb_prem') AS prmb_prem,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prmb_entry') AS prmb_entry,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_risk_mem_benefits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
