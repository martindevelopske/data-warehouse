-- source: stg_gin_admin_fee_policies  pk: afp_code
SELECT
  afp_code,
  afp_adf_code,
  afp_pol_policy_no,
  afp_date,
  afp_created_by,
  afp_pol_batch_no,
  afp_scl_code,
  afp_share_amt_type,
  afp_share_value,
  afp_retention_amt_type,
  afp_retention_value,
  afp_share_amt,
  afp_quote_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY afp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_admin_fee_policies') }}
ORDER BY afp_code, valid_from
