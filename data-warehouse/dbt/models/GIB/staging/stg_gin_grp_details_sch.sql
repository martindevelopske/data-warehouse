-- source: GIB.tq_gis.gin_grp_details_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_code') AS grpd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_grp_code') AS grpd_grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_benefit') AS grpd_benefit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_free_cover') AS grpd_free_cover,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grpd_medical_req') AS grpd_medical_req,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_exp_rider') AS grpd_exp_rider,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grpd_terr_limit') AS grpd_terr_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_ipu_code') AS grpd_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_qr_code') AS grpd_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpd_qsr_code') AS grpd_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_grp_details_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
