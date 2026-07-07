-- source: stg_gin_ispa_details  pk: ispa_code
SELECT
  ispa_code,
  ispa_ipu_code,
  ispa_name,
  ispa_age,
  ispa_id,
  ispa_phone,
  ispa_scope,
  ispa_qr_code,
  ispa_qsr_code,
  ispa_ben_relation,
  ispa_dob,
  ispa_event,
  ispa_passport_no,
  ispa_paben_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ispa_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ispa_details') }}
ORDER BY ispa_code, valid_from
