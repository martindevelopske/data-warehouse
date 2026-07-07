-- source: GIB.tq_gis.gin_issues_track  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ist_code')  AS ist_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_dept') AS ist_dept,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_date') AS ist_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_caller') AS ist_caller,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_ref_no') AS ist_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_ref_type') AS ist_ref_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_task') AS ist_task,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_problem_desc') AS ist_problem_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_implications') AS ist_implications,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ist_status') AS ist_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_status_dt') AS ist_status_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_sol_category') AS ist_sol_category,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_sol_remarks') AS ist_sol_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_sol_by') AS ist_sol_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_sol_date') AS ist_sol_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_feedback_dt') AS ist_feedback_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_caller_satisfaction') AS ist_caller_satisfaction,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ist_status_by') AS ist_status_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ist_prod_code') AS ist_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_issues_track'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
