-- source: GIB.tq_gis.gin_pol_misc_scl_fees  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_code') AS pmsf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_pofe_code') AS pmsf_pofe_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_scl_code') AS pmsf_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_amount') AS pmsf_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_payable') AS pmsf_payable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmsf_vatable') AS pmsf_vatable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_vat_rate') AS pmsf_vat_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_vat_amt') AS pmsf_vat_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmsf_whtx') AS pmsf_whtx,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_whtx_rate') AS pmsf_whtx_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_whtx_amt') AS pmsf_whtx_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmsf_risk_wef_dt') AS pmsf_risk_wef_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmsf_risk_wet_dt') AS pmsf_risk_wet_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_ipu_id') AS pmsf_ipu_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_ipu_code') AS pmsf_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pmsf_remarks') AS pmsf_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmsf_vattowithhold_amnt') AS pmsf_vattowithhold_amnt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_misc_scl_fees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
