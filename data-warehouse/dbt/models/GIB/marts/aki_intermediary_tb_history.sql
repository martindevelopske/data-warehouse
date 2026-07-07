-- source: stg_aki_intermediary_tb  pk: name
SELECT
  name,
  firstname,
  middlename,
  lastname,
  pinno,
  companyregistrationno,
  registrationdate,
  postaladdress,
  town,
  street,
  district,
  province,
  hometelephoneno,
  officetelephoneno,
  mobiletelephoneno,
  privateemailaddress,
  officeemailaddress,
  persontypeindicator,
  nationalidno,
  passport,
  dateofbirth,
  intermediarytypecode,
  occupation,
  clntid,
  clntgender,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY name ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_intermediary_tb') }}
ORDER BY name, valid_from
