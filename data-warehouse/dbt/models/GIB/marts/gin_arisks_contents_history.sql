-- source: stg_gin_arisks_contents  pk: gac_code
SELECT
  gac_code,
  gac_ipu_code,
  gac_item,
  gac_description,
  gac_sum_insured,
  gac_excess_amt,
  gac_minimum_amt,
  gac_qr_code,
  gac_qsr_code,
  gac_item_breakdown,
  gac_valuation_basis,
  gac_section,
  gac_event_dates_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gac_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_arisks_contents') }}
ORDER BY gac_code, valid_from
