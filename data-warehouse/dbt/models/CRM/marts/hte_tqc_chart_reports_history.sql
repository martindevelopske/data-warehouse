-- source: stg_hte_tqc_chart_reports  pk: rn_
SELECT
  rn_,
  chrt_rpt_code,
  chrt_rpt_created_by,
  chrt_rpt_created_date,
  chrt_rpt_dashboard_code,
  chrt_rpt_description,
  chrt_rpt_dimensions,
  chrt_rpt_filter,
  chrt_rpt_folder_id,
  chrt_rpt_measures,
  chrt_rpt_name,
  chrt_rpt_sort,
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
FROM {{ ref('stg_hte_tqc_chart_reports') }}
ORDER BY rn_, valid_from
