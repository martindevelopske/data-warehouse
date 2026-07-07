-- source: GIB.tq_gis.gin_hosp_bereav_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpbr_code') AS hpbr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpbr_ipu_code') AS hpbr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpbr_person') AS hpbr_person,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpbr_age')  AS hpbr_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpbr_relationship') AS hpbr_relationship,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hpbr_hopcash') AS hpbr_hopcash,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hpbr_hopbereav_type') AS hpbr_hopbereav_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_hosp_bereav_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
