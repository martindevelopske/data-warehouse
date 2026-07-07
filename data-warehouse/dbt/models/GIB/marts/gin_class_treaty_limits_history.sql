-- source: stg_gin_class_treaty_limits  pk: ctl_code
SELECT
  ctl_code,
  ctl_rei_code,
  ctl_clt_code,
  ctl_scl_code,
  ctl_cede_rate,
  ctl_rate_type,
  ctl_si_start_from,
  ctl_limit_amt,
  ctl_as_code,
  ctl_fi_cede_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ctl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_class_treaty_limits') }}
ORDER BY ctl_code, valid_from
