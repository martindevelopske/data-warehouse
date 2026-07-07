-- source: stg_gin_health_sch  pk: health_ipu_code
SELECT
  health_ipu_code,
  health_code,
  health_name_occupation,
  health_benefit1,
  health_benefit2,
  health_max_benefit,
  health_benefit_per_wk,
  health_benfit_per_accnt,
  health_age,
  health_itemno,
  health_occupation,
  health_basis,
  health_est_no,
  health_est_anual_earngs,
  health_qr_code,
  health_qsr_code,
  health_repart,
  health_for_med,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY health_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_health_sch') }}
ORDER BY health_ipu_code, valid_from
