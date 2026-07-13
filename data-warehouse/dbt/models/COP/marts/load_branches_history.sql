-- source: stg_load_branches  pk: brn_sht_desc
SELECT
  brn_sht_desc,
  brn_code,
  region,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brn_sht_desc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_load_branches') }}
ORDER BY brn_sht_desc, valid_from
