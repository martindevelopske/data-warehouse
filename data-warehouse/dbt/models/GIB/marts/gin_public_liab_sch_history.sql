-- source: stg_gin_public_liab_sch  pk: plsh_code
SELECT
  plsh_code,
  plsh_ipu_code,
  plsh_business,
  plsh_premises,
  plsh_elev_desc,
  plsh_territory,
  plsh_any_accident,
  plsh_any_period,
  plsh_ann_turnover,
  plsh_excess,
  plsh_conveyance_mode,
  plsh_deductible,
  plsh_other_employees,
  plsh_est_gross_fees,
  plsh_partners,
  plsh_notes,
  plsh_qr_code,
  plsh_qsr_code,
  plsh_public,
  plsh_any_liability,
  plsh_ann_premium_cover,
  plsh_any_person,
  plsh_any_event,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY plsh_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_public_liab_sch') }}
ORDER BY plsh_code, valid_from
