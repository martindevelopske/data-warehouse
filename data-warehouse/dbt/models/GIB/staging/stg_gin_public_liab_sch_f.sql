-- source: GIB.tq_gis.gin_public_liab_sch_f  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_code')  AS plf_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_item_no') AS plf_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_item_desc') AS plf_item_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_limit') AS plf_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_premises') AS plf_premises,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_public') AS plf_public,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_ipu_code') AS plf_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_qr_code') AS plf_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_qsr_code') AS plf_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_project_title') AS plf_project_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_principal') AS plf_principal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plf_ann_premium_cover') AS plf_ann_premium_cover,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plf_no_of_directors') AS plf_no_of_directors,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_public_liab_sch_f'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
