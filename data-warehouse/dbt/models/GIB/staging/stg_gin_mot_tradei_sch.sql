-- source: GIB.tq_gis.gin_mot_tradei_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_item_no') AS mti_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mti_ipu_code') AS mti_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_own_dmg_per_vec') AS mti_own_dmg_per_vec,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_own_dmg_per_eve') AS mti_own_dmg_per_eve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_bd_inj_per_vec') AS mti_bd_inj_per_vec,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_bd_inj_per_eve') AS mti_bd_inj_per_eve,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_prop_dmg_per_vec') AS mti_prop_dmg_per_vec,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mti_prop_dmg_per_eve') AS mti_prop_dmg_per_eve,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mot_tradei_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
