-- source: stg_tqc_kpi  pk: kpi_code
SELECT
  kpi_code,
  kpi_user_group_code,
  kpi_task,
  kpi_sub_task,
  kpi_parameter,
  kpi_unit,
  kpi_comment,
  kpi_task_code,
  kpi_sub_task_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY kpi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_kpi') }}
ORDER BY kpi_code, valid_from
