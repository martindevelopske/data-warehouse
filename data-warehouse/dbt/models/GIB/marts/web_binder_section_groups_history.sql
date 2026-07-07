-- source: stg_web_binder_section_groups  pk: wbsg_gsp_code
SELECT
  wbsg_gsp_code,
  wbsg_gs_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wbsg_gsp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_web_binder_section_groups') }}
ORDER BY wbsg_gsp_code, valid_from
