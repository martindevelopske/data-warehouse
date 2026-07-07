-- source: GIB.tq_gis.gin_pol_med_cat_dep_type_dets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_code') AS pmcdtd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_pmcfd_code') AS pmcdtd_pmcfd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_dep_code') AS pmcdtd_dep_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_males') AS pmcdtd_males,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_females') AS pmcdtd_females,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pmcdtd_total') AS pmcdtd_total,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_med_cat_dep_type_dets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
