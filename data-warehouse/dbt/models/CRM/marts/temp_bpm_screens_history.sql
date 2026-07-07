-- source: stg_temp_bpm_screens  pk: scrn_code
SELECT
  scrn_code,
  scrn_task_desc,
  scrn_name,
  scrn_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY scrn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_bpm_screens') }}
ORDER BY scrn_code, valid_from
