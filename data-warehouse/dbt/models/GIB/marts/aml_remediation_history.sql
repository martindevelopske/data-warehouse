-- source: stg_aml_remediation  pk: clnt_code
SELECT
  clnt_code,
  clttype,
  policyno,
  surname,
  name,
  taxnumber,
  idtype,
  id_no,
  id_expiry,
  dobirth,
  residentialaddress,
  poboxno,
  postcd,
  town,
  county,
  country,
  citizenship,
  nationality,
  gender,
  marital_status,
  phonenumber,
  purposeinsurance,
  premfreq,
  distributechannel,
  sourceoffunds,
  occupation,
  industrialoccupation,
  employed,
  selfemployed,
  anniversay,
  modifiedby,
  modifydate,
  industrialoccupation_code,
  sourceoffunds_code,
  nationality_code,
  citizenship_code,
  country_code,
  county_code,
  town_code,
  status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aml_remediation') }}
ORDER BY clnt_code, valid_from
