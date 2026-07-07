-- source: stg_claims_data_tbl  pk: claimnumber
SELECT
  claimnumber,
  policynumber,
  classcode,
  vehregnumber,
  chassisnumber,
  enginenumber,
  claimtype,
  incidentdatetime,
  eventseries,
  eventdate,
  causeofclaim,
  location,
  financingcompany,
  amountfinanced,
  postaladdress,
  physicaladdress,
  insuredtelephone,
  insuredid,
  insuredname,
  insuredpinno,
  insuredemail,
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
FROM {{ ref('stg_claims_data_tbl') }}
ORDER BY claimnumber, valid_from
