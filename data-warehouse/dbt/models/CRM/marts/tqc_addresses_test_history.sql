-- source: stg_tqc_addresses_test  pk: addr_code
SELECT
  addr_code,
  addr_created_by,
  addr_created_date,
  addr_modified_by,
  addr_modified_date,
  addr_box_no,
  addr_estate,
  addr_fax,
  addr_house,
  addr_utility_address,
  addr_phonenumber,
  addr_physical_addr,
  addr_postal_code,
  addr_residence_town,
  addr_road,
  addr_utility_proof,
  addr_zip,
  addr_cou_code,
  addr_sts_code,
  addr_town_code,
  sequence_name,
  next_val,
  addr_tpa_code,
  addr_phone_number,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY addr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_addresses_test') }}
ORDER BY addr_code, valid_from
