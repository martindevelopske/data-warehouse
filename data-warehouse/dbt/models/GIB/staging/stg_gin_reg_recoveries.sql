-- source: GIB.tq_gis.gin_reg_recoveries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grc_code')  AS grc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_cmb_claim_no') AS grc_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_pol_policy_no') AS grc_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_insured') AS grc_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_client') AS grc_client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_product') AS grc_product,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_risk') AS grc_risk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_loss_date') AS grc_loss_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_risk_wef') AS grc_risk_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_risk_wet') AS grc_risk_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_loss_desc') AS grc_loss_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_booked_by') AS grc_booked_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_admit_liability') AS grc_admit_liability,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_insured_reg_no') AS grc_insured_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_third_party_insurer') AS grc_third_party_insurer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_third_party_reg_no') AS grc_third_party_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_third_party_cover_type') AS grc_third_party_cover_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_created_by') AS grc_created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grc_created_by_code') AS grc_created_by_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_created_on') AS grc_created_on,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grc_modified_by') AS grc_modified_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grc_grc_modified_by_code') AS grc_grc_modified_by_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grc_modified_on') AS grc_modified_on,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reg_recoveries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
