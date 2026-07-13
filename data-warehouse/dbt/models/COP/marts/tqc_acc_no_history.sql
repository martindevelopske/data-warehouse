-- source: stg_tqc_acc_no  pk: tac_no
SELECT
  tac_no,
  tac_twn_code,
  tac_acc_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tac_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_acc_no') }}
ORDER BY tac_no, valid_from
