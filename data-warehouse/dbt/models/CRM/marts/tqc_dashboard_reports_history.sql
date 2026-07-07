-- source: stg_tqc_dashboard_reports  pk: drpt_id
SELECT
  drpt_id,
  drpt_length,
  drpt_order,
  drpt_width,
  drpt_chrt_rpt_code,
  drpt_dashboard_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY drpt_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_dashboard_reports') }}
ORDER BY drpt_id, valid_from
