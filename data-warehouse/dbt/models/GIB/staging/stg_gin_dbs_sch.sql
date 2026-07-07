-- source: GIB.tq_gis.gin_dbs_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbs_code')  AS dbs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbs_ipu_code') AS dbs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbs_beneficiary_name') AS dbs_beneficiary_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbs_relationship') AS dbs_relationship,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbs_date_of_brth') AS dbs_date_of_brth,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbs_split_pct') AS dbs_split_pct,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbs_item_no') AS dbs_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dbs_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
