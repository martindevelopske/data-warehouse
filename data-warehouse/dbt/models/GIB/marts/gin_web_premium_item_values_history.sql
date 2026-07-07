-- source: stg_gin_web_premium_item_values  pk: gwpiv_code
SELECT
  gwpiv_code,
  gwpiv_bind_code,
  gwpiv_bind_name,
  gwpiv_prem_item_name,
  gwpiv_prem_item_value,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gwpiv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_premium_item_values') }}
ORDER BY gwpiv_code, valid_from
