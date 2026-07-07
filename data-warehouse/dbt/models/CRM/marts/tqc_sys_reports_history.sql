-- source: stg_tqc_sys_reports  pk: rpt_code
SELECT
  rpt_code,
  rpt_sys_code,
  rpt_name,
  rpt_description,
  rpt_applctn_level,
  rpt_active,
  rpt_sys_report,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_reports') }}
ORDER BY rpt_code, valid_from
