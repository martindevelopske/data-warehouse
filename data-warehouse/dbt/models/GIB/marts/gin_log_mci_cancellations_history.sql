-- source: stg_gin_log_mci_cancellations  pk: mclgc_code
SELECT
  mclgc_code,
  mclgc_ipu_code,
  mclgc_pol_batch_no,
  mclgc_status,
  mclgc_msg,
  mclgc_prepared_date,
  mclgc_cancelled,
  mclgc_ucr_code,
  mclgc_mci_code,
  mclgc_cancellation_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mclgc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_log_mci_cancellations') }}
ORDER BY mclgc_code, valid_from
