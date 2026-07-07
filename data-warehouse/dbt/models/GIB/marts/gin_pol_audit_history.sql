-- source: stg_gin_pol_audit  pk: paud_code
SELECT
  paud_code,
  paud_pol_policy_no,
  paud_pol_batch_no,
  paud_pol_ren_endos_no,
  paud_user,
  paud_date_time,
  paud_tran_no,
  paud_tran_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY paud_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_audit') }}
ORDER BY paud_code, valid_from
