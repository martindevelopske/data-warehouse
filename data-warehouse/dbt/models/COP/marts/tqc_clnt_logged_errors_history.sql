-- source: stg_tqc_clnt_logged_errors  pk: log_id
SELECT
  log_id,
  log_desc,
  log_cnl_pin,
  log_cln_reg,
  log_cln_code,
  log_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY log_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_clnt_logged_errors') }}
ORDER BY log_id, valid_from
