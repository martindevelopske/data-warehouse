-- source: stg_gin_sys_subunits_options  pk: gsso_code
SELECT
  gsso_code,
  gsso_gsmsd_code,
  gsso_option_name,
  gsso_option_desc,
  gsso_order,
  gsso_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsso_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sys_subunits_options') }}
ORDER BY gsso_code, valid_from
