-- source: CRM.tq_crm.tqc_kpi  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_code')  AS kpi_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_user_group_code') AS kpi_user_group_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_task') AS kpi_task,
  JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_sub_task') AS kpi_sub_task,
  JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_parameter') AS kpi_parameter,
  JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_unit') AS kpi_unit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_comment') AS kpi_comment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_task_code') AS kpi_task_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_sub_task_code') AS kpi_sub_task_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_kpi'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
