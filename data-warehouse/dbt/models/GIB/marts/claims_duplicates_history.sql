-- source: stg_claims_duplicates  pk: cmb_ipu_code
SELECT
  cmb_ipu_code,
  cmb_claim_no,
  cmb_loss_desc,
  cmb_loss_date_time,
  cmb_ipu_id,
  cmb_pol_policy_no,
  etl_load_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmb_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_claims_duplicates') }}
ORDER BY cmb_ipu_code, valid_from
