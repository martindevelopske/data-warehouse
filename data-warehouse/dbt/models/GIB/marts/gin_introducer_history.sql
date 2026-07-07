-- source: stg_gin_introducer  pk: intro_code
SELECT
  intro_code,
  intro_surname,
  intro_other_names,
  intro_staff_no,
  intro_grp_co,
  intro_postal_add,
  intro_town,
  intro_pin,
  intro_id_reg,
  intro_dob,
  intro_remarks,
  intro_zip,
  intro_zip_name,
  intro_usr_id,
  intro_bru_code,
  intro_email,
  intro_wef,
  intro_wet,
  intro_agn_code,
  intro_type,
  intro_fee_allowed,
  intro_mobile_tel,
  intro_tel,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY intro_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_introducer') }}
ORDER BY intro_code, valid_from
