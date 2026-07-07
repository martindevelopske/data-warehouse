-- source: GIB.tq_gis.gin_mat_damage_excess  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_code')  AS mde_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_ipu_code') AS mde_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_item_no') AS mde_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mde_peril') AS mde_peril,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_comm')  AS mde_comm,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_res')   AS mde_res,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_qr_code') AS mde_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mde_qsr_code') AS mde_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mat_damage_excess'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
