-- source: GIB.tq_gis.hte_gin_dispatch_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_code')   AS dd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_organization_code') AS dd_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_report_code') AS dd_report_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_version') AS dd_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_lvl') AS dd_doc_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_report_desc') AS dd_report_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_report_name') AS dd_report_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_dispatch_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
