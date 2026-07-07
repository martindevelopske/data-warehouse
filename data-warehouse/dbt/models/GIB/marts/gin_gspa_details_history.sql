-- source: stg_gin_gspa_details  pk: gspa_code
SELECT
  gspa_code,
  gspa_ipu_code,
  gspa_name,
  gspa_class,
  gspa_beneficiary,
  gspa_qr_code,
  gspa_qsr_code,
  gspa_phone_no,
  gspa_id_no,
  gspa_pin,
  gspa_email,
  gspa_paben_code,
  gspa_dob,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gspa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_gspa_details') }}
ORDER BY gspa_code, valid_from
