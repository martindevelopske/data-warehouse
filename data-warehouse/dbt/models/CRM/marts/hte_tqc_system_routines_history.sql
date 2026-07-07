-- source: stg_hte_tqc_system_routines  pk: rn_
SELECT
  rn_,
  tsr_code,
  tsr_sys_code,
  tsr_descriptions,
  tsr_function,
  tsr_sht_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_tqc_system_routines') }}
ORDER BY rn_, valid_from
