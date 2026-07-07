-- source: GIB.tq_gis.gin_med_members_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_code')  AS med_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_ipu_code') AS med_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_mem_code') AS med_mem_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_status') AS med_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_loading_factor') AS med_loading_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_excess_amt') AS med_excess_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_excess_type') AS med_excess_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_wef')  AS med_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_wet')  AS med_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_created_by') AS med_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_card_issued') AS med_card_issued,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_card_issue_date') AS med_card_issue_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_in_card_listing') AS med_in_card_listing,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_med_code') AS med_med_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_tran_status') AS med_tran_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_nhif_exempt') AS med_nhif_exempt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'med_pol_batch_no') AS med_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_loading_remarks') AS med_loading_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_category') AS med_category,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_med_wef') AS med_med_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_med_wet') AS med_med_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_member_type') AS med_member_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_limit') AS med_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_age')  AS med_age,
  JSONExtractString(if(op = 'd', before_data, after_data), 'med_mem_name') AS med_mem_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_med_members_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
