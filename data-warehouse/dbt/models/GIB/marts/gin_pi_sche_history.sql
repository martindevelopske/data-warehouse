-- source: stg_gin_pi_sche  pk: pise_item_no
SELECT
  pise_item_no,
  pise_section,
  pise_per_claim,
  pise_per_period,
  pise_ipu_code,
  pise_excess_deduct,
  pise_cvr_or_ext,
  pise_code,
  pise_qr_code,
  pise_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pise_item_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pi_sche') }}
ORDER BY pise_item_no, valid_from
