-- source: stg_tqc_client_logs  pk: clntl_code
SELECT
  clntl_code,
  clntl_field,
  clntl_old_value,
  clntl_new_value,
  clntl_action,
  clntl_date,
  clntl_clnt_code,
  clntl_posted_by,
  clntl_no,
  clntl_browser,
  clntl_remote_addr,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clntl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_client_logs') }}
ORDER BY clntl_code, valid_from
