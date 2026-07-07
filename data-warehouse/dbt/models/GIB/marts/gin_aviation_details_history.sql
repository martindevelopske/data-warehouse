-- source: stg_gin_aviation_details  pk: avd_code
SELECT
  avd_code,
  avd_liability,
  avd_interest,
  avd_situation,
  avd_sum_insured,
  avd_type,
  avd_ipu_code,
  avd_pol_batch_no,
  avd_cert_no,
  avd_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY avd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_aviation_details') }}
ORDER BY avd_code, valid_from
