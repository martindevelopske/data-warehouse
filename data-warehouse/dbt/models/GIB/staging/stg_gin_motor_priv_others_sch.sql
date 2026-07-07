-- source: GIB.tq_gis.gin_motor_priv_others_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_code')  AS mpo_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpo_ipu_code') AS mpo_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_limitations_use') AS mpo_limitations_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_geographical_limits') AS mpo_geographical_limits,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpo_authorised_driver') AS mpo_authorised_driver,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_priv_others_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
