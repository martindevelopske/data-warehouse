-- source: stg_tqc_backup_systems  pk: bksys_sys_code
SELECT
  bksys_sys_code,
  bksys_timestamp,
  bksys_completed,
  bksys_username,
  bksys_logfile,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bksys_sys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_backup_systems') }}
ORDER BY bksys_sys_code, valid_from
