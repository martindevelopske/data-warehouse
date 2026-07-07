-- source: stg_gin_boiler_sch  pk: boil_code
SELECT
  boil_code,
  boil_ipu_code,
  boil_item_no,
  boil_machine_code,
  boil_description,
  boil_year_manf,
  boil_sum_insured,
  boil_indemnity_limit,
  boil_qr_code,
  boil_qsr_code,
  boil_deductible_pi,
  boil_deductible_yn,
  boil_deductible,
  boil_section,
  boil_type,
  boil_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY boil_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_boiler_sch') }}
ORDER BY boil_code, valid_from
