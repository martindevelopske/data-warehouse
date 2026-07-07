-- source: stg_gin_first_loss_rates  pk: firstlr_code
SELECT
  firstlr_code,
  firstlr_from,
  firstlr_not_exceeding,
  firstlr_annual_disc_rate,
  firstlr_div_factor,
  firstlr_wef,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY firstlr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_first_loss_rates') }}
ORDER BY firstlr_code, valid_from
