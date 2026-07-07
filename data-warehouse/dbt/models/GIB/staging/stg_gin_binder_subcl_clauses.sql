-- source: GIB.tq_gis.gin_binder_subcl_clauses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsccl_code') AS bsccl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsccl_cls_code') AS bsccl_cls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsccl_cls_sht_desc') AS bsccl_cls_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsccl_bind_code') AS bsccl_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsccl_scl_code') AS bsccl_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsccl_cls_heading') AS bsccl_cls_heading,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsccl_cls_mandatory') AS bsccl_cls_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsccl_wording') AS bsccl_wording,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bsccl_web_ordering') AS bsccl_web_ordering,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bsccl_cls_wording') AS bsccl_cls_wording,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_binder_subcl_clauses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
