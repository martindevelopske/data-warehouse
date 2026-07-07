-- source: stg_gin_loss_ratio_targets  pk: lrt_code
SELECT
  lrt_code,
  lrt_motor,
  lrt_non_motor,
  lrt_brn_code,
  lrt_gby_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lrt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_loss_ratio_targets') }}
ORDER BY lrt_code, valid_from
