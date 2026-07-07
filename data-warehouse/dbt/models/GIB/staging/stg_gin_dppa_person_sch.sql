-- source: GIB.tq_gis.gin_dppa_person_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dppa_code') AS dppa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dppa_ipu_code') AS dppa_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dppa_item_no') AS dppa_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppa_person') AS dppa_person,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dppa_dob') AS dppa_dob,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dppa_person_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
