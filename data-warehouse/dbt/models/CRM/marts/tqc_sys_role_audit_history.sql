-- source: stg_tqc_sys_role_audit  pk: srlsl_code
SELECT
  srlsl_code,
  srlsl_field,
  srlsl_old_value,
  srlsl_new_value,
  srlsl_action,
  srlsl_date,
  srlsl_srls_code,
  srlsl_posted_by,
  srlsl_no,
  srlsl_remote_addr,
  srlsl_browser,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY srlsl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_sys_role_audit') }}
ORDER BY srlsl_code, valid_from
