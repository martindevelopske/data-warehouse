-- source: stg_gin_trans_date_corrections  pk: trans_no
SELECT
  trans_no,
  new_date,
  old_date,
  policy_no,
  claim_no,
  updated,
  ggt_date_changed,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trans_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_trans_date_corrections') }}
ORDER BY trans_no, valid_from
