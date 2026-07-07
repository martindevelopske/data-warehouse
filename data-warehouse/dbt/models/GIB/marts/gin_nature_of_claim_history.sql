-- source: stg_gin_nature_of_claim  pk: noc_code
SELECT
  noc_code,
  noc_sht_desc,
  noc_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY noc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_nature_of_claim') }}
ORDER BY noc_code, valid_from
