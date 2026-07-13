-- source: stg_client_dataload  pk: client_code
SELECT
  client_code,
  client_name,
  client_dob,
  physical_address,
  postal_address,
  country,
  telephone_no,
  fax,
  gender,
  occupation,
  id_no,
  pin_no,
  client_bank_name,
  bank_branch,
  bank_acct_no,
  email,
  town,
  passport_no,
  credit_allowed,
  credit_limit,
  marital_status,
  comm_mode,
  payment_mode,
  client_type,
  client_title,
  branch_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY client_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_client_dataload') }}
ORDER BY client_code, valid_from
