-- source: stg_gin_web_travellers  pk: trvl_code
SELECT
  trvl_code,
  trvl_ipu_code,
  trvl_name,
  trvl_age,
  trvl_destination,
  trvl_wef,
  trvl_wet,
  trvl_owner,
  trvl_dob,
  trvl_kin,
  trvl_contact,
  trvl_passport_no,
  trvl_from_location,
  trvl_quote_passport_no,
  trvl_qr_code,
  trvl_quot_code,
  trvl_email,
  trvl_clnt_code,
  trvl_wcou_id,
  trvl_id_number,
  trvl_organisation,
  trvl_pin,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trvl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_travellers') }}
ORDER BY trvl_code, valid_from
