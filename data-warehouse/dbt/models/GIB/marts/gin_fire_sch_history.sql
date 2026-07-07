-- source: stg_gin_fire_sch  pk: fsch_code
SELECT
  fsch_code,
  fsch_ipu_code,
  fsch_property_insured,
  fsch_amt,
  fsch_declared_amt,
  fsch_item_no,
  fsch_section,
  fsch_qr_code,
  fsch_qsr_code,
  fsch_location,
  fsch_first_loss,
  fsch_limit_aol,
  fsch_risk_type,
  fsch_name,
  fsch_address_line,
  fsch_city,
  fsch_state,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fsch_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fire_sch') }}
ORDER BY fsch_code, valid_from
