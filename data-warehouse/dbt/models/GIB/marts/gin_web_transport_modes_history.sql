-- source: stg_gin_web_transport_modes  pk: code
SELECT
  code,
  sht_desc,
  description,
  web_show,
  applicable_taxes,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_transport_modes') }}
ORDER BY code, valid_from
