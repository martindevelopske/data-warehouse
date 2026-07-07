-- source: stg_tqc_system_routines  pk: tsr_code
SELECT
  tsr_code,
  tsr_sys_code,
  tsr_sht_desc,
  tsr_function,
  tsr_descriptions,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_system_routines') }}
ORDER BY tsr_code, valid_from
