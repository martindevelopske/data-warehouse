-- source: stg_gin_policy_declarations  pk: poldc_code
SELECT
  poldc_code,
  poldc_policy_no,
  poldc_decl_no,
  poldc_decl_date,
  poldc_uw_yr,
  poldc_decl_amount,
  poldc_authorised,
  poldc_authorised_date,
  poldc_decl_batch_no,
  poldc_authorised_by,
  poldc_prepared_by,
  poldc_pol_debit,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY poldc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_policy_declarations') }}
ORDER BY poldc_code, valid_from
