-- source: stg_tqc_shedlock  pk: shedlock_id
SELECT
  shedlock_id,
  name,
  lock_untill,
  locked_at,
  locked_by,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY shedlock_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_shedlock') }}
ORDER BY shedlock_id, valid_from
