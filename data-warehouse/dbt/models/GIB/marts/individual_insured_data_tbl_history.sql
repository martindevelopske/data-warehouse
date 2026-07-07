-- source: stg_individual_insured_data_tbl  pk: pdtc
SELECT
  pdtc,
  policyno,
  uwyr,
  lastname,
  othernames,
  gender,
  clnt_pin,
  id_reg,
  passportno,
  dlno,
  dob,
  dlfdte,
  postadd,
  phyadd1,
  phyadd2,
  phyadd3,
  telno,
  emailadd,
  occupation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pdtc ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_individual_insured_data_tbl') }}
ORDER BY pdtc, valid_from
