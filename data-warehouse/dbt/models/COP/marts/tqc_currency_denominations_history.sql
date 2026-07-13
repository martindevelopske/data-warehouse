-- source: stg_tqc_currency_denominations  pk: cud_code
SELECT
  cud_code,
  cud_cur_code,
  cud_value,
  cud_name,
  cud_wef,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cud_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_currency_denominations') }}
ORDER BY cud_code, valid_from
