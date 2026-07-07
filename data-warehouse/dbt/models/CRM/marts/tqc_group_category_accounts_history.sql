-- source: stg_tqc_group_category_accounts  pk: gtacc_code
SELECT
  gtacc_code,
  gtacc_grpt_usr_code,
  gtacc_acc_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gtacc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_group_category_accounts') }}
ORDER BY gtacc_code, valid_from
