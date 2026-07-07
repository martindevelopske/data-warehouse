-- source: stg_gin_full_instalment_days  pk: id_instlmt_day
SELECT
  id_instlmt_day,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY id_instlmt_day ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_full_instalment_days') }}
ORDER BY id_instlmt_day, valid_from
