-- source: stg_hte_tqc_dashboard_reports  pk: rn_
SELECT
  rn_,
  drpt_chrt_rpt_code,
  drpt_dashboard_code,
  drpt_id,
  drpt_length,
  drpt_order,
  drpt_width,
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
FROM {{ ref('stg_hte_tqc_dashboard_reports') }}
ORDER BY rn_, valid_from
