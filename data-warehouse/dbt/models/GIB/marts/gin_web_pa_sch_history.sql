-- source: stg_gin_web_pa_sch  pk: wpas_code
SELECT
  wpas_code,
  wpas_ipu_code,
  wpas_benefit,
  wpas_event,
  wpas_amt,
  wpas_item_no,
  wpas_qr_code,
  wpas_qsr_code,
  wpas_coverage,
  wpas_liability_limit,
  wpas_premium,
  wpas_pa_ttd,
  wpas_pa_perm,
  wpas_pa_med,
  wpas_dob,
  wpas_grade,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY wpas_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_web_pa_sch') }}
ORDER BY wpas_code, valid_from
