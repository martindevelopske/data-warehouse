-- source: GIB.tq_gis.gin_money_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_code')  AS msh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_ipu_code') AS msh_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_safe_name') AS msh_safe_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_safe_fix_method') AS msh_safe_fix_method,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_safe_make_yr') AS msh_safe_make_yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_safe_size') AS msh_safe_size,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_safe_wght') AS msh_safe_wght,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_itemno') AS msh_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_purchase_dt') AS msh_purchase_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_new_sec_hand') AS msh_new_sec_hand,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_cost_price') AS msh_cost_price,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_present_est_val') AS msh_present_est_val,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_qr_code') AS msh_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msh_qsr_code') AS msh_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msh_make') AS msh_make,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_money_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
