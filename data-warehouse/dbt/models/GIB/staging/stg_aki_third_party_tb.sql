-- source: GIB.tq_gis.aki_third_party_tb  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimant') AS claimant,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmb_pol_policy_no') AS cmb_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cld_phone') AS cld_phone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cld_address') AS cld_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cld_pin')  AS cld_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cld_id_no') AS cld_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'property_id') AS property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'damage_suffered') AS damage_suffered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cld_dt_dob') AS cld_dt_dob,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'aki_third_party_tb'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
