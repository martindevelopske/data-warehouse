-- source: GIB.tq_gis.gin_group_traveler_details  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtd_code') AS ggtd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtd_grp_code') AS ggtd_grp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_policy_no') AS ggtd_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_name') AS ggtd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_dob') AS ggtd_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_passport_no') AS ggtd_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_beneficiary') AS ggtd_beneficiary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_contact') AS ggtd_contact,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtd_discount') AS ggtd_discount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtd_pol_code') AS ggtd_pol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_groupname') AS ggtd_groupname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_source_country') AS ggtd_source_country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_group_type') AS ggtd_group_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_comp_id') AS ggtd_comp_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_status') AS ggtd_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ggtd_quot_no') AS ggtd_quot_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_email') AS ggtd_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_beneficiary_contact') AS ggtd_beneficiary_contact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_ailment_desc') AS ggtd_ailment_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_client') AS ggtd_client,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ggtd_old_passport_no') AS ggtd_old_passport_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_group_traveler_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
