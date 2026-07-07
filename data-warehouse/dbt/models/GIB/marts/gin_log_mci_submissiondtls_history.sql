-- source: stg_gin_log_mci_submissiondtls  pk: mclgs_code
SELECT
  mclgs_code,
  mclgs_ipu_code,
  mclgs_pol_batch_no,
  mclgs_ucr_code,
  mclgs_status,
  mclgs_msg,
  mclgs_prepared_date,
  mclgs_type,
  mclgs_submited,
  mclgs_mci_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mclgs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_log_mci_submissiondtls') }}
ORDER BY mclgs_code, valid_from
