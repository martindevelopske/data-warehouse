-- source: GIB.tq_gis.hte_gin_product_sub_classes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_code')  AS clp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_pol_doc_order_no') AS clp_pol_doc_order_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_prg_code') AS clp_prg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_pro_code') AS clp_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_scl_code') AS clp_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_wef')  AS clp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_wet')  AS clp_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_version') AS clp_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_mandatory') AS clp_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_pro_sht_desc') AS clp_pro_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_unwr_scr_code') AS clp_unwr_scr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_product_sub_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
