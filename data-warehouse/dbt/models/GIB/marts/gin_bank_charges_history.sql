-- source: stg_gin_bank_charges  pk: bcr_code
SELECT
  bcr_code,
  bcr_bnk_code,
  bcr_rate,
  bcr_date_from,
  bcr_date_to,
  bcr_rate_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bcr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bank_charges') }}
ORDER BY bcr_code, valid_from
