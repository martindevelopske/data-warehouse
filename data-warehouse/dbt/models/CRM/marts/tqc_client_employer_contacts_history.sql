-- source: stg_tqc_client_employer_contacts  pk: code
SELECT
  code,
  clnt_code,
  employer_code,
  contact_name,
  title,
  phone_number,
  email_address,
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
FROM {{ ref('stg_tqc_client_employer_contacts') }}
ORDER BY code, valid_from
