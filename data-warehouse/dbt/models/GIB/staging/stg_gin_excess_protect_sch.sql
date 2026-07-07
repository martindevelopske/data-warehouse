-- source: GIB.tq_gis.gin_excess_protect_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_ipu_code') AS excp_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_reg_no') AS excp_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_make') AS excp_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_cubic_capacity') AS excp_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_yr_manft') AS excp_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_carry_capacity') AS excp_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_value') AS excp_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_body_type') AS excp_body_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_covt_code') AS excp_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_covt_sht_desc') AS excp_covt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_itemno') AS excp_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_pol_policy_no') AS excp_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_pol_agn_code') AS excp_pol_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_wef') AS excp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'excp_wet') AS excp_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_qr_code') AS excp_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'excp_qsr_code') AS excp_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_excess_protect_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
