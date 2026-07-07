-- source: stg_insured_company_clms_data_tbl  pk: claimnumber
SELECT
  claimnumber,
  lastnameothernames,
  postaladdress,
  town,
  street,
  hometelephoneno,
  officetelephoneno,
  mobiletelephoneno,
  privateemailaddress,
  pinnumber,
  idnumber,
  passpornumber,
  vehicleregno,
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
FROM {{ ref('stg_insured_company_clms_data_tbl') }}
ORDER BY claimnumber, valid_from
