-- source: GIB.tq_gis.gin_b_boxfiles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_code')  AS bbf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_agency_code') AS bbf_agency_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_agency') AS bbf_agency,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_pdt_code') AS bbf_pdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_year')  AS bbf_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_usedno') AS bbf_usedno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_done_date') AS bbf_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_done_by') AS bbf_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_remarks') AS bbf_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bbf_file_code') AS bbf_file_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_agnt_code') AS bbf_agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bbf_pro_code') AS bbf_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_b_boxfiles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
