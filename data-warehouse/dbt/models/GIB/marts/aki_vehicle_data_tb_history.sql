-- source: stg_aki_vehicle_data_tb  pk: registrationno
SELECT
  registrationno,
  motorvehiclecode,
  chassisno,
  engineno,
  logbookno,
  vehiclemake,
  vehiclemakecode,
  vehiclemodel,
  vehiclemodelcode,
  bodytype,
  bodytypecode,
  yearofmanufacture,
  cubiccapacity,
  color,
  colorcode,
  estimatedvalueamount,
  vehiclepurpose,
  vehiclepurposecode,
  carryingcapacity,
  vehicleconditionstatus,
  policyno,
  reference,
  product,
  procode,
  proindstrcode,
  clnttitl,
  itemdesc,
  value,
  riskpremium,
  riskfap,
  tonnage,
  geographicallimits,
  client,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY registrationno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_aki_vehicle_data_tb') }}
ORDER BY registrationno, valid_from
