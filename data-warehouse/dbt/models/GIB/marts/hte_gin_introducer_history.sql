-- source: stg_hte_gin_introducer  pk: rn_
SELECT
  rn_,
  intro_agn_code,
  intro_bru_code,
  intro_code,
  intro_staff_no,
  intro_dob,
  intro_wef,
  intro_wet,
  intro_email,
  intro_fee_allowed,
  intro_grp_co,
  intro_id_reg,
  intro_mobile_tel,
  intro_other_names,
  intro_pin,
  intro_postal_add,
  intro_remarks,
  intro_surname,
  intro_tel,
  intro_town,
  intro_type,
  intro_usr_id,
  intro_zip,
  intro_zip_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_introducer') }}
ORDER BY rn_, valid_from
