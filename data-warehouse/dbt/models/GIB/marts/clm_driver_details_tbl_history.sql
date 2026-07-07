-- source: stg_clm_driver_details_tbl  pk: claimnumber
SELECT
  claimnumber,
  policynumber,
  vehiclereg,
  firstmiddlelastname,
  othernames,
  telephone,
  pinnumber,
  licensenumber,
  dateofbirth,
  datefirstlicensed,
  idnumber,
  passportnumber,
  gender,
  occupation,
  postaladdress,
  town,
  currentphysicaladdress,
  hometelephoneno,
  mobiletelephoneno,
  psvlicensenumber,
  emailaddress,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY claimnumber ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_clm_driver_details_tbl') }}
ORDER BY claimnumber, valid_from
