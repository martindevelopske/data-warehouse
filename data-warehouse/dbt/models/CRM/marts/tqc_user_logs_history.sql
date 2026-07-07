-- source: stg_tqc_user_logs  pk: usrl_code
SELECT
  usrl_code,
  usrl_field,
  usrl_old_value,
  usrl_new_value,
  usrl_action,
  usrl_date,
  usrl_usr_code,
  usrl_posted_by,
  usrl_no,
  usrl_remote_addr,
  usrl_browser,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usrl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_user_logs') }}
ORDER BY usrl_code, valid_from
