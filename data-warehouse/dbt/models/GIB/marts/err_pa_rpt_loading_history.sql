-- source: stg_err_pa_rpt_loading  pk: err_pol_batch_no
SELECT
  err_pol_batch_no,
  err_pol_policyno,
  err_message,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY err_pol_batch_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_err_pa_rpt_loading') }}
ORDER BY err_pol_batch_no, valid_from
