-- source: stg_commission_error_log  pk: cel_code
SELECT
  cel_code,
  cel_mtran_cr_no,
  cel_mtran_dr_no,
  cel_cop_code,
  cel_copdt_code,
  cel_copdt_trans_no,
  cel_date,
  cel_user,
  cel_errmsg,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cel_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_commission_error_log') }}
ORDER BY cel_code, valid_from
