-- source: stg_jbpm4_sys_deployments  pk: jsd_sys_code
SELECT
  jsd_sys_code,
  jsd_jpdl_name,
  jsd_jpdl_file_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY jsd_sys_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cop_jbpm4_sys_deployments') }}
ORDER BY jsd_sys_code, valid_from
