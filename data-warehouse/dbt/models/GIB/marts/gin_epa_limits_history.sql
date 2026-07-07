-- source: stg_gin_epa_limits  pk: epl_code
SELECT
  epl_code,
  epl_benefit,
  epl_bind_code,
  epl_binder_desc,
  epl_option,
  epl_covt_code,
  epl_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY epl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_epa_limits') }}
ORDER BY epl_code, valid_from
