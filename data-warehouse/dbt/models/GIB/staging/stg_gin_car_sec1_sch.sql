-- source: GIB.tq_gis.gin_car_sec1_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csi_ipu_code') AS csi_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csi_code')  AS csi_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csi_items') AS csi_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csi_amt')   AS csi_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csi_deductibles') AS csi_deductibles,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_car_sec1_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
