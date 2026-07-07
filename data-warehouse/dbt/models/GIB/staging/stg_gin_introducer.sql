-- source: GIB.tq_gis.gin_introducer  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intro_code') AS intro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_surname') AS intro_surname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_other_names') AS intro_other_names,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intro_staff_no') AS intro_staff_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_grp_co') AS intro_grp_co,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_postal_add') AS intro_postal_add,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_town') AS intro_town,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_pin') AS intro_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_id_reg') AS intro_id_reg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_dob') AS intro_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_remarks') AS intro_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_zip') AS intro_zip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_zip_name') AS intro_zip_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_usr_id') AS intro_usr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intro_bru_code') AS intro_bru_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_email') AS intro_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_wef') AS intro_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_wet') AS intro_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'intro_agn_code') AS intro_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_type') AS intro_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_fee_allowed') AS intro_fee_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_mobile_tel') AS intro_mobile_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'intro_tel') AS intro_tel,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_introducer'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
