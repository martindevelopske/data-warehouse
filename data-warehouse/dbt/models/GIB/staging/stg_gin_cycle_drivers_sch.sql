-- source: GIB.tq_gis.gin_cycle_drivers_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cds_code')  AS cds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cds_ipu_code') AS cds_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cds_driver_names') AS cds_driver_names,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cds_itemno') AS cds_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cds_qr_code') AS cds_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cds_qsr_code') AS cds_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cycle_drivers_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
