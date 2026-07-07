-- source: stg_gin_reports  pk: rpt_name
SELECT
  rpt_name,
  rpt_module,
  rpt_title,
  rpt_parameters,
  rpt_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpt_name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reports') }}
ORDER BY rpt_name, valid_from
