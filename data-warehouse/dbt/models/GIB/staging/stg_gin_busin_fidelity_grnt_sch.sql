-- source: GIB.tq_gis.gin_busin_fidelity_grnt_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfgs_code') AS bfgs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfgs_ipu_code') AS bfgs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bfgs_insureds') AS bfgs_insureds,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bfgs_occupation') AS bfgs_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bfgs_si')  AS bfgs_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bfgs_item_no') AS bfgs_item_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfgs_qr_code') AS bfgs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bfgs_qsr_code') AS bfgs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_busin_fidelity_grnt_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
