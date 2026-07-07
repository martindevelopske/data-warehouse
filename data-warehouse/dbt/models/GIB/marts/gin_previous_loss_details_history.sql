-- source: stg_gin_previous_loss_details  pk: pld_from_year
SELECT
  pld_from_year,
  pld_to_year,
  pld_nof_items,
  pld_nof_losses,
  pld_desc,
  pld_third_party_amt,
  pld_ipu_code,
  pld_itemno,
  pld_qr_code,
  pld_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pld_from_year ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_previous_loss_details') }}
ORDER BY pld_from_year, valid_from
