-- source: GIB.tq_gis.gin_fidelity_grnt_category_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_ipu_code') AS fgcs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fgcs_category') AS fgcs_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_person_limit') AS fgcs_person_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_other_limit') AS fgcs_other_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_code') AS fgcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_qr_code') AS fgcs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fgcs_qsr_code') AS fgcs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_fidelity_grnt_category_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
