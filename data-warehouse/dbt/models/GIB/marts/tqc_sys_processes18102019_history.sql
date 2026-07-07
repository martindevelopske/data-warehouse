-- source: stg_tqc_sys_processes18102019  pk: sprc_code
SELECT
  sprc_code,
  sprc_sys_code,
  sprc_process,
  sprc_bpm_id,
  sprc_sht_desc,
  sprc_jpdl_desc,
  sprc_visible,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_processes18102019') }}
ORDER BY sprc_code, valid_from
