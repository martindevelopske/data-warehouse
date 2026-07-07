-- source: GIB.tq_gis.gin_survey  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_code')  AS srv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_detail') AS srv_detail,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_survey_dt') AS srv_survey_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_property_id') AS srv_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_alp_proposal_no') AS srv_alp_proposal_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_pol_policy_no') AS srv_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_pol_ren_endos_no') AS srv_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srv_cmb_claim_no') AS srv_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_ipp_code') AS srv_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srv_ipu_code') AS srv_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_survey'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
