-- source: GIB.tq_gis.gin_workmen_comp_secb_sch  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_code') AS wcsb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_ipu_code') AS wcsb_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_occupation') AS wcsb_occupation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_covered') AS wcsb_covered,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_est_no_emp') AS wcsb_est_no_emp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_est_total_sal') AS wcsb_est_total_sal,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_itemno') AS wcsb_itemno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_qr_code') AS wcsb_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wcsb_qsr_code') AS wcsb_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_death') AS wcsb_death,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_ptd') AS wcsb_ptd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_ttd') AS wcsb_ttd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_med_exp') AS wcsb_med_exp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_funeral_exp') AS wcsb_funeral_exp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wcsb_occptnl_diseases') AS wcsb_occptnl_diseases,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_workmen_comp_secb_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
