-- source: stg_gin_sys_mod_subunits_inputs  pk: gsmsi_code
SELECT
  gsmsi_code,
  gsmsi_gsmsd_code,
  gsmsi_value,
  gsmsi_row,
  gsmsi_column,
  gsmsi_mode_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gsmsi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sys_mod_subunits_inputs') }}
ORDER BY gsmsi_code, valid_from
