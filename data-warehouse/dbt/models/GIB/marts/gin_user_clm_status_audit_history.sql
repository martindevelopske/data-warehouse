-- source: stg_gin_user_clm_status_audit  pk: ucla_code
SELECT
  ucla_code,
  ucla_new_ucls_code,
  ucla_prev_ucls_code,
  ucla_cmb_claim_no,
  ucla_dt_changed,
  ucla_usr_username,
  ucla_active,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ucla_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_user_clm_status_audit') }}
ORDER BY ucla_code, valid_from
