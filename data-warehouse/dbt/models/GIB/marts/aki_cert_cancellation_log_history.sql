-- source: stg_aki_cert_cancellation_log  pk: accl_code
SELECT
  accl_code,
  accl_contra_pol_batch_no,
  accl_cert_pol_batch_no,
  accl_ipu_code,
  accl_apcd_code,
  accl_not_cancelled_reason,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_cert_cancellation_log') }}
ORDER BY accl_code, valid_from
