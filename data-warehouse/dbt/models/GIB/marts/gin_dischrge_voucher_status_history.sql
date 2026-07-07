-- source: stg_gin_dischrge_voucher_status  pk: dvs_code
SELECT
  dvs_code,
  dvs_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY dvs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_dischrge_voucher_status') }}
ORDER BY dvs_code, valid_from
