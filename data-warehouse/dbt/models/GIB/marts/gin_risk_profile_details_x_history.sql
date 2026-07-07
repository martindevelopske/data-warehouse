-- source: stg_gin_risk_profile_details_x  pk: rprofd_row_num
SELECT
  rprofd_row_num,
  rprofd_rprofm_code,
  rprofd_range_from,
  rprofd_range_to,
  rprofd_no_of_risks,
  rprofd_si,
  rprofd_prem,
  rprofd_no_of_claim,
  rprofd_claim_amt,
  rprofd_net_si,
  rprofd_retained_prem,
  rprofd_retained_si,
  rprofd_fstsup_prem,
  rprofd_fstsup,
  rprofd_secsup,
  rprofd_secsup_prem,
  rprofd_facre,
  rprofd_facre_prem,
  rprofd_qsprem,
  rprofd_qssi,
  rprofd_mand_prem,
  rprofd_mand_si,
  rprofd_claim_os_net,
  rprofd_os_reserve_gross,
  rprofd_os_reserve_net,
  rprofd_os_reserve_quota,
  rprofd_os_reserve_mand,
  rprofd_os_reserve_fstsup,
  rprofd_os_reserve_secsup,
  rprofd_os_reserve_facre,
  rprofd_rng_prof_id,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rprofd_row_num ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_profile_details_x') }}
ORDER BY rprofd_row_num, valid_from
