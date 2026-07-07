-- source: stg_geminiaclients  pk: clientcode
SELECT
  clientcode,
  clientname,
  clienttype,
  genderid,
  registrationno,
  passportno,
  pinno,
  smsno,
  title,
  physicaladdr,
  creditallowed,
  creditlimit,
  postaladdr,
  postalcode,
  country,
  email,
  dob,
  branchname,
  loaded,
  clntcode,
  commmode,
  paymentmode,
  incorporation,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clientcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_geminiaclients') }}
ORDER BY clientcode, valid_from
