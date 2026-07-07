-- source: stg_tqc_agency_holding_company  pk: ahc_code
SELECT
  ahc_code,
  ahc_name,
  ahc_postal_address,
  ahc_physical_address,
  ahc_telephone_number,
  ahc_mobile_number,
  ahc_contact_person,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ahc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agency_holding_company') }}
ORDER BY ahc_code, valid_from
