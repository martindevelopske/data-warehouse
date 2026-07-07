-- source: stg_ik_prem  pk: sht_desc
SELECT
  sht_desc,
  client,
  policy,
  pdt,
  premium,
  year,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_prem') }}
ORDER BY sht_desc, valid_from
