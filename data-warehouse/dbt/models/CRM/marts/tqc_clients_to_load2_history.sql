-- source: stg_tqc_clients_to_load2  pk: clientcode
SELECT
  clientcode,
  lastname,
  clientaddress1,
  clientaddress2,
  towncode,
  phone1,
  sex,
  faxnumber,
  email,
  gis_clnt_code,
  names,
  firstname,
  middlename,
  title,
  idnumber,
  phone2,
  loaded,
  oldclientcode,
  dob,
  occupation,
  passportno,
  clnt_type,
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
FROM {{ ref('stg_tqc_clients_to_load2') }}
ORDER BY clientcode, valid_from
