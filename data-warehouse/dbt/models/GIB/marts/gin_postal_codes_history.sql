-- source: stg_gin_postal_codes  pk: pc_code
SELECT
  pc_code,
  pc_name,
  pc_town,
  pc_fetched_from_aims,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_postal_codes') }}
ORDER BY pc_code, valid_from
