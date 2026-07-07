-- source: stg_tqc_user_attached_accounts  pk: uaa_code
SELECT
  uaa_code,
  uaa_grpt_usr_code,
  uaa_acc_code,
  uaa_usr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uaa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_attached_accounts') }}
ORDER BY uaa_code, valid_from
