-- source: stg_tqc_nok_details  pk: nok_code
SELECT
  nok_code,
  nok_tpa_code,
  nok_fullname,
  nok_identity_type,
  nok_identity_number,
  nok_email_address,
  nok_sms_number,
  nok_phone_number,
  nok_relationship,
  nok_created_by,
  nok_created_date,
  nok_modified_by,
  nok_modified_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY nok_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_nok_details') }}
ORDER BY nok_code, valid_from
