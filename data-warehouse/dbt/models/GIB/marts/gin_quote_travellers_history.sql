-- source: stg_gin_quote_travellers  pk: trvl_quote_code
SELECT
  trvl_quote_code,
  trvl_quote_ipu_code,
  trvl_quote_name,
  trvl_quote_age,
  trvl_quote_destination,
  trvl_quote_wef,
  trvl_quote_wet,
  trvl_quote_owner,
  trvl_quote_dob,
  trvl_quote_kin,
  trvl_quote_contact,
  trvl_quote_passport_no,
  trvl_quote_from_location,
  trvl_quote_quot_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trvl_quote_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quote_travellers') }}
ORDER BY trvl_quote_code, valid_from
