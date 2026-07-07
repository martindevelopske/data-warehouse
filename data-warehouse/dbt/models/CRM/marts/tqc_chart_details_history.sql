-- source: stg_tqc_chart_details  pk: chart_code
SELECT
  chart_code,
  chart_background_color,
  chart_border_color,
  chart_criteria,
  chart_dashboard_id,
  chart_description,
  chart_folder_id,
  chart_name,
  chart_type,
  chart_user_code,
  chart_color_scheme,
  chart_color_scheme_id,
  chart_even_color,
  chart_even_odd_applies_to,
  chart_length,
  chart_odd_color,
  chart_order,
  chart_width,
  chart_chrt_rpt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY chart_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_chart_details') }}
ORDER BY chart_code, valid_from
