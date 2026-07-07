-- source: stg_aki_policy_holder_tb  pk: name
SELECT
  name,
  firstname,
  middlename,
  lastname,
  occupation,
  gender,
  pinno,
  companyregistrationno,
  driverlicenseno,
  registrationdate,
  licensingdate,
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
  passportno,
  dateofbirth,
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
FROM {{ ref('stg_aki_policy_holder_tb') }}
ORDER BY name, valid_from
