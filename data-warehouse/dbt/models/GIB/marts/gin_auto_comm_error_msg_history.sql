-- source: stg_gin_auto_comm_error_msg  pk: acem_code
SELECT
  acem_code,
  acem_date,
  acem_copdt_trans_no,
  acem_user,
  acem_err_msg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acem_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_auto_comm_error_msg') }}
ORDER BY acem_code, valid_from
