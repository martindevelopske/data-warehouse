-- source: GIB.tq_gis.gin_trans_authority_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tar_id')    AS tar_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tar_ipu_code') AS tar_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_date') AS tar_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_date_posted') AS tar_date_posted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_post_status') AS tar_post_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_post_response') AS tar_post_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_created_by') AS tar_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_posted_by') AS tar_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_registration_no') AS tar_registration_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tar_year_of_manufucture') AS tar_year_of_manufucture,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_chassis_no') AS tar_chassis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_engine_no') AS tar_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_make') AS tar_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_model') AS tar_model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_insured_name') AS tar_insured_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_insured_pin') AS tar_insured_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tar_schedule_data_saved') AS tar_schedule_data_saved,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_trans_authority_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
