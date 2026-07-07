-- source: stg_gin_motor_priv_others_sch  pk: mpo_code
SELECT
  mpo_code,
  mpo_ipu_code,
  mpo_limitations_use,
  mpo_geographical_limits,
  mpo_authorised_driver,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpo_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_motor_priv_others_sch') }}
ORDER BY mpo_code, valid_from
