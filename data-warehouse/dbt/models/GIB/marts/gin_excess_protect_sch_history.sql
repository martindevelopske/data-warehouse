-- source: stg_gin_excess_protect_sch  pk: excp_ipu_code
SELECT
  excp_ipu_code,
  excp_reg_no,
  excp_make,
  excp_cubic_capacity,
  excp_yr_manft,
  excp_carry_capacity,
  excp_value,
  excp_body_type,
  excp_covt_code,
  excp_covt_sht_desc,
  excp_itemno,
  excp_pol_policy_no,
  excp_pol_agn_code,
  excp_wef,
  excp_wet,
  excp_qr_code,
  excp_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY excp_ipu_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_excess_protect_sch') }}
ORDER BY excp_ipu_code, valid_from
