-- source: stg_tqc_approval_details  pk: apd_id
SELECT
  apd_id,
  apd_sys_code,
  apd_sprsa_code,
  apd_date_created,
  apd_date_approved,
  apd_action,
  apd_comments,
  apd_usrid,
  apd_level,
  apd_trans_id,
  apd_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY apd_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_approval_details') }}
ORDER BY apd_id, valid_from
