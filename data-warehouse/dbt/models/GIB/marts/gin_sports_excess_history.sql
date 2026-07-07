-- source: stg_gin_sports_excess  pk: sprte_code
SELECT
  sprte_code,
  sprte_ipu_code,
  sprte_excess_amt,
  sprte_excess_minimum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sprte_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sports_excess') }}
ORDER BY sprte_code, valid_from
