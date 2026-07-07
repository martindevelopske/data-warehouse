-- source: stg_gin_migration_clients  pk: gmc_acc_no
SELECT
  gmc_acc_no,
  gmc_branch,
  gmc_client_name,
  gmc_type,
  gmc_open_cash,
  gmc_030_days,
  gmc_3160_days,
  gmc_6190_days,
  gmc_91180_days,
  gmc_181365_days,
  gmc_over365_days,
  gmc_balance,
  gmc_acc_migrated,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gmc_acc_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_migration_clients') }}
ORDER BY gmc_acc_no, valid_from
