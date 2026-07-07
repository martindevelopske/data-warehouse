-- source: stg_gin_introducer_batches  pk: intrb_code
SELECT
  intrb_code,
  intrb_intro_code,
  intrb_date_from,
  intrb_date_to,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY intrb_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_introducer_batches') }}
ORDER BY intrb_code, valid_from
