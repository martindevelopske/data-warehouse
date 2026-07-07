-- source: stg_aki_driver_data_tb  pk: name
SELECT
  name,
  firstname,
  middlename,
  lastname,
  pinno,
  insuredpinno,
  driverlicenseno,
  gender,
  licensingdate,
  dateofbirth,
  employmentcode,
  privateemailaddress,
  officeemailaddress,
  persontypeindicator,
  nationalidno,
  passportno,
  driverdob,
  driveridno,
  town,
  vodlicenceissuedt,
  vodlicenceexpirydt,
  vodotherdriver,
  drivergender,
  idno,
  occupation,
  clnt_gender,
  physicaladdrs,
  postaladdrs,
  mobno,
  cntpin,
  clnttel1,
  clnttel2,
  phyaddrs,
  clienttype,
  compreg,
  province,
  district,
  sclindstrcode,
  scldesc,
  propertyid,
  itemdesc,
  clntid,
  value,
  covtshtdesc,
  compname,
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
FROM {{ ref('stg_aki_driver_data_tb') }}
ORDER BY name, valid_from
