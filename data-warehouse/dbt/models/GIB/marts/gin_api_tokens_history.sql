-- source: stg_gin_api_tokens  pk: gat_token
SELECT
  gat_token,
  gat_date_issued,
  gat_expiry_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gat_token ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_api_tokens') }}
ORDER BY gat_token, valid_from
