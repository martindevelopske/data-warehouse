-- source: GIB.tq_gis.gin_product_sub_classes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_pro_code') AS clp_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_pro_sht_desc') AS clp_pro_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_scl_code') AS clp_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_code')  AS clp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_prg_code') AS clp_prg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_mandatory') AS clp_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_wef')  AS clp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_wet')  AS clp_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_unwr_scr_code') AS clp_unwr_scr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_sect_desc') AS clp_sect_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_sec_order') AS clp_sec_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_new_pro_code') AS clp_new_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_new_scl_code') AS clp_new_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_v4_unwr_scr_code') AS clp_v4_unwr_scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clp_pol_doc_order_no') AS clp_pol_doc_order_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clp_version') AS clp_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_product_sub_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
