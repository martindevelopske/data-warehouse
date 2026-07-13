-- source: stg_tqc_agents_to_load  pk: accountcode
SELECT
  accountcode,
  accounttype,
  accountname,
  agentaddress1,
  agentaddress2,
  citytowncode,
  idnumber,
  contactperson,
  phoneno,
  faxnumber,
  emailaddress,
  joiningdate,
  totalbalance,
  postedon,
  loaded,
  gis_agn_code,
  createdby,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY accountcode ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agents_to_load') }}
ORDER BY accountcode, valid_from
