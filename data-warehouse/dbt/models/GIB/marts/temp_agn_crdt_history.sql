-- source: stg_temp_agn_crdt  pk: agn_acc_code
SELECT
  agn_acc_code,
  acc_name,
  credit_limit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agn_acc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_temp_agn_crdt') }}
ORDER BY agn_acc_code, valid_from
