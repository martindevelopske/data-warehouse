-- source: GIB.tq_gis.gin_security_documents_history  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_code')  AS sdc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_self_insured') AS sdc_self_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_ipu_code') AS sdc_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_cover_from') AS sdc_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_cover_to') AS sdc_cover_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_policy_no') AS sdc_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_cover_types') AS sdc_cover_types,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_sdt_code') AS sdc_sdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_insurance_company') AS sdc_insurance_company,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_risk_id') AS sdc_risk_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_risk_value') AS sdc_risk_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdc_pol_ren_endos_no') AS sdc_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_pol_batch_no') AS sdc_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdc_prp_code') AS sdc_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_security_documents_history'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
