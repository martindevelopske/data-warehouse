-- source: GIB.tq_gis.gin_marine_hull_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_code')  AS mhs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_ipu_code') AS mhs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_reg_no') AS mhs_reg_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_value') AS mhs_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_made') AS mhs_made,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_dock_port') AS mhs_dock_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_capacity') AS mhs_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_passangers') AS mhs_passangers,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_maintainance') AS mhs_maintainance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_yr_mfctr') AS mhs_yr_mfctr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_use')  AS mhs_use,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_owner') AS mhs_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_weight_vessel') AS mhs_weight_vessel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_qr_code') AS mhs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mhs_qsr_code') AS mhs_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mhs_rate') AS mhs_rate,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_hull_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
