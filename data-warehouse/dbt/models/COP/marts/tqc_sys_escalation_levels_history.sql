-- source: stg_tqc_sys_escalation_levels  pk: tsel_code
SELECT
  tsel_code,
  tsel_jsd_sys_code,
  tsel_jsd_jpdl_name,
  tsel_activity_name,
  tsel_level,
  tsel_assignee,
  tsel_duration,
  tsel_cc,
  tsel_tsrc_code,
  tsel_msgt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsel_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_escalation_levels') }}
ORDER BY tsel_code, valid_from
