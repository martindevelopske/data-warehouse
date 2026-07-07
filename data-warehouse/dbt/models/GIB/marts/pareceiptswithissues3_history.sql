-- source: stg_pareceiptswithissues3  pk: datereceipted
SELECT
  datereceipted,
  policyno,
  nameofclient,
  amtpd,
  remarks,
  policydetails,
  multipaymentamt,
  sorted,
  issue,
  batchno,
  loadingerror,
  wrongbatchno,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY datereceipted ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_pareceiptswithissues3') }}
ORDER BY datereceipted, valid_from
