-- source: stg_sp_dataload  pk: code
SELECT
  code,
  name,
  status,
  dob,
  contact_person,
  physical_address,
  postal_address,
  tel_no,
  fax,
  gender,
  pin_no,
  email,
  town,
  country,
  id_no,
  account_type,
  postal_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_sp_dataload') }}
ORDER BY code, valid_from
