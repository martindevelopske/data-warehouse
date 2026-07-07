-- source: GIB.tq_gis.gin_quot_remark  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_gr_code') AS qrmk_gr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrmk_gr_sht_desc') AS qrmk_gr_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_pro_code') AS qrmk_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_quot_code') AS qrmk_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrmk_quot_no') AS qrmk_quot_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_quot_revision_no') AS qrmk_quot_revision_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_qp_code') AS qrmk_qp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrmk_remark') AS qrmk_remark,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrmk_gr_editable') AS qrmk_gr_editable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrmk_sbr_scl_code') AS qrmk_sbr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrmk_gr_heading') AS qrmk_gr_heading,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quot_remark'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
