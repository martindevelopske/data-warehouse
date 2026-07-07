-- source: stg_gin_account_types  pk: act_code
SELECT
  act_code,
  act_account_type,
  act_type_sht_desc,
  act_wthtx_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY act_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_account_types') }}
ORDER BY act_code, valid_from
