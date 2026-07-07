-- source: stg_gin_ibnr_detailed  pk: ib_code
SELECT
  ib_code,
  ib_uirans_code,
  ib_scl_code,
  ib_brn_code,
  ib_cur_code,
  ib_pol_policy_no,
  ib_pol_batch_no,
  ib_ipu_code,
  ib_property_id,
  ib_policy_cover_from,
  ib_policy_cover_to,
  ib_gross_prem,
  ib_mand_prem,
  ib_quota_prem,
  ib_fstsup_prem,
  ib_secsup_prem,
  ib_facre_prem,
  ib_facob_prem,
  ib_pool_prem,
  ib_cur_rate,
  ib_own_prem,
  ib_grs_premium,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ib_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ibnr_detailed') }}
ORDER BY ib_code, valid_from
