-- source: stg_clm_thrd_party_lawyer_dtls_tbl  pk: claimnumber
SELECT
  claimnumber,
  policynumber,
  vehiclereg,
  lawyername,
  companyname,
  telno,
  emailaddress,
  contactaddress,
  town,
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
FROM {{ ref('stg_clm_thrd_party_lawyer_dtls_tbl') }}
ORDER BY claimnumber, valid_from
