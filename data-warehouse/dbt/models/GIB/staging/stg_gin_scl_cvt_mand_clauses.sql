-- source: GIB.tq_gis.gin_scl_cvt_mand_clauses  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_code') AS scvtmc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_cls_code') AS scvtmc_cls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_sclcovt_code') AS scvtmc_sclcovt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_scl_code') AS scvtmc_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvtmc_cls_sht_desc') AS scvtmc_cls_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvmtc_cls_mandatory') AS scvmtc_cls_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scvtmc_web_ordering') AS scvtmc_web_ordering,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scvtmc_version') AS scvtmc_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_scl_cvt_mand_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
