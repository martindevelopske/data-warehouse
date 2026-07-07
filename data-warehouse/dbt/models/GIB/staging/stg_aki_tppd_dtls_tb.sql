-- source: GIB.tq_gis.aki_tppd_dtls_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimant') AS claimant,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'motor_vehicle_code') AS motor_vehicle_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicle_reg_no') AS vehicle_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chasis_no') AS chasis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'engine_no') AS engine_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_tppd_dtls_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
