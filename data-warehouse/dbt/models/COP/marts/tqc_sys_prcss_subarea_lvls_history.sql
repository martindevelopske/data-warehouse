-- source: stg_tqc_sys_prcss_subarea_lvls  pk: spsal_code
SELECT
  spsal_code,
  spsal_sprsa_code,
  spsal_spsat_code,
  spsal_level,
  spsal_approver_type,
  spsal_approver_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spsal_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_prcss_subarea_lvls') }}
ORDER BY spsal_code, valid_from
