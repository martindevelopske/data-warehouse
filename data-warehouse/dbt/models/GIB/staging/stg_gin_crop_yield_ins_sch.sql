-- source: GIB.tq_gis.gin_crop_yield_ins_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cyi_code')  AS cyi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cyi_ipu_code') AS cyi_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_county') AS cyi_county,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_ins_unit_area') AS cyi_ins_unit_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_crop') AS cyi_crop,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_yeld_measr_unt') AS cyi_yeld_measr_unt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cyi_lngtrm_expctd_yld') AS cyi_lngtrm_expctd_yld,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_expctd_yield_data_src') AS cyi_expctd_yield_data_src,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_cvrge_pct') AS cyi_cvrge_pct,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_ins_yield_per_acre') AS cyi_ins_yield_per_acre,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_ins_area') AS cyi_ins_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_val_per_unt_yld') AS cyi_val_per_unt_yld,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cyi_si')    AS cyi_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_ins_start_dt') AS cyi_ins_start_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cyi_ins_period_days') AS cyi_ins_period_days,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cyi_ins_expr_dt') AS cyi_ins_expr_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_crop_yield_ins_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
