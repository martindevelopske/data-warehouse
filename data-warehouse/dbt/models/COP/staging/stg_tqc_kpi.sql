-- source: COP.tq_crm.tqc_kpi  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'KPI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_code')) AS kpi_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_USER_GROUP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'KPI_USER_GROUP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_user_group_code')) AS kpi_user_group_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_TASK'), JSONExtractString(if(op = 'd', before_data, after_data), 'KPI_TASK'), JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_task')) AS kpi_task,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_SUB_TASK'), JSONExtractString(if(op = 'd', before_data, after_data), 'KPI_SUB_TASK'), JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_sub_task')) AS kpi_sub_task,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_PARAMETER'), JSONExtractString(if(op = 'd', before_data, after_data), 'KPI_PARAMETER'), JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_parameter')) AS kpi_parameter,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'KPI_UNIT'), JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_unit')) AS kpi_unit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'KPI_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'kpi_comment')) AS kpi_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_TASK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'KPI_TASK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_task_code')) AS kpi_task_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KPI_SUB_TASK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'KPI_SUB_TASK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'kpi_sub_task_code')) AS kpi_sub_task_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_kpi'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
