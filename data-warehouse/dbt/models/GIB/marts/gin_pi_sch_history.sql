-- source: stg_gin_pi_sch  pk: pis_code
SELECT
  pis_code,
  pis_item_no,
  pis_section,
  pis_per_claim,
  pis_per_period,
  pis_ipu_code,
  pis_excess_deduct,
  pis_cvr_or_ext,
  pis_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pis_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pi_sch') }}
ORDER BY pis_code, valid_from
