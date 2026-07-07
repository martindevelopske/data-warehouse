-- source: stg_tqc_sys_mod_subunits_inputs  pk: tsmsi_code
SELECT
  tsmsi_code,
  tsmsi_tsmsd_code,
  tsmsi_value,
  tsmsi_mode_code,
  tsmsi_row,
  tsmsi_column,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tsmsi_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_mod_subunits_inputs') }}
ORDER BY tsmsi_code, valid_from
