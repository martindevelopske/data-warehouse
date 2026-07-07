-- source: GIB.tq_gis.bcm_teams  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'team_name') AS team_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'team_leader') AS team_leader,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alt_t_leader') AS alt_t_leader,
  JSONExtractString(if(op = 'd', before_data, after_data), 'alt_work_space') AS alt_work_space,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'max_staff_ds') AS max_staff_ds,
  JSONExtractString(if(op = 'd', before_data, after_data), 'team_code') AS team_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bo_staff')  AS bo_staff,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fo_staff')  AS fo_staff,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'bcm_teams'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
