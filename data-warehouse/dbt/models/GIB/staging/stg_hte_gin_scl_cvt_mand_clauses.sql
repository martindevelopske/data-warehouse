-- source: GIB.tq_gis.hte_gin_scl_cvt_mand_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_cls_code') AS scvtmc_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_code') AS scvtmc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_scl_code') AS scvtmc_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_sclcovt_code') AS scvtmc_sclcovt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvmtc_cls_mandatory') AS scvmtc_cls_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvtmc_cls_sht_desc') AS scvtmc_cls_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_scl_cvt_mand_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
