-- source: GIB.tq_gis.gin_dp_schedules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsch_code') AS dsch_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsch_sect_code') AS dsch_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsch_item_name') AS dsch_item_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsch_item_value') AS dsch_item_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsch_qrl_code') AS dsch_qrl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsch_qr_code') AS dsch_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsch_item_model') AS dsch_item_model,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dp_schedules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
