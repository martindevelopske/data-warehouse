-- source: stg_tqc_sys_subunits_options  pk: tsso_code
SELECT
  tsso_code,
  tsso_tsmsd_code,
  tsso_option_name,
  tsso_option_desc,
  tsso_order,
  tsso_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsso_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_subunits_options') }}
ORDER BY tsso_code, valid_from
