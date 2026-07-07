-- source: stg_user_authorization_roles  pk: uar_usr_id
SELECT
  uar_usr_id,
  uar_arol_id,
  uar_cr_date,
  uar_arol_status,
  uar_rv_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY uar_usr_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_user_authorization_roles') }}
ORDER BY uar_usr_id, valid_from
