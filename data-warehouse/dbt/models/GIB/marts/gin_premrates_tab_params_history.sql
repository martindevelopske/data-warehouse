-- source: stg_gin_premrates_tab_params  pk: prptm_code
SELECT
  prptm_code,
  prptm_grp_code,
  prptm_position,
  prptm_prprm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prptm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_premrates_tab_params') }}
ORDER BY prptm_code, valid_from
