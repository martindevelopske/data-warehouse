-- source: stg_gin_bpm_task_pointsbk  pk: tbtp_code
SELECT
  tbtp_code,
  tbtp_sprc_code,
  tptp_desc,
  tptp_sht_desc,
  tptp_sys_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tbtp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bpm_task_pointsbk') }}
ORDER BY tbtp_code, valid_from
