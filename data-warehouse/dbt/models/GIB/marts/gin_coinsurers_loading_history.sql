-- source: stg_gin_coinsurers_loading  pk: cnl_code
SELECT
  cnl_code,
  cnl_pol_policy_no,
  cnl_pol_ren_endos_no,
  cnl_pol_batch_no,
  cnl_agn_code,
  cnl_agn_sht_desc,
  cnl_aga_code,
  cnl_aga_sht_desc,
  cnl_leader,
  cnl_percentage,
  cnl_compute_fee,
  cnl_fee_rate,
  cnl_fee_amt,
  cnl_policy_no,
  cnl_commission_allowed,
  cnl_commission_rate,
  cnl_transferred,
  cnl_remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cnl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_coinsurers_loading') }}
ORDER BY cnl_code, valid_from
