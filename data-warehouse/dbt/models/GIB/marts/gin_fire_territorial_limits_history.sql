-- source: stg_gin_fire_territorial_limits  pk: ftl_code
SELECT
  ftl_code,
  ftl_ipu_code,
  ftl_territ_limits,
  ftl_qr_code,
  ftl_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ftl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_territorial_limits') }}
ORDER BY ftl_code, valid_from
