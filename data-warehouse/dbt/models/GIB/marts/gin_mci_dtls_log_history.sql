-- source: stg_gin_mci_dtls_log  pk: gmdl_code
SELECT
  gmdl_code,
  gmdl_ucr_code,
  gmdl_mci_code,
  gmdl_ipu_code,
  gmsl_status,
  gmsl_remarks,
  gmsl_status_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gmdl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_mci_dtls_log') }}
ORDER BY gmdl_code, valid_from
