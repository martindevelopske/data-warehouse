-- source: stg_gin_unearned_summary  pk: usum_code
SELECT
  usum_code,
  usum_utrans_code,
  usum_scl_code,
  usum_brn_code,
  usum_cur_code,
  usum_gross_prem,
  usum_gross_comm,
  usum_mand_prem,
  usum_mand_comm,
  usum_quota_prem,
  usum_quota_comm,
  usum_fstsup_prem,
  usum_fstsup_comm,
  usum_secsup_prem,
  usum_secsup_comm,
  usum_facre_prem,
  usum_facre_comm,
  usum_facob_prem,
  usum_facob_comm,
  usum_pool_prem,
  usum_pool_comm,
  usum_prev_usum_code,
  usum_unearned_prem,
  usum_unearned_com,
  usum_cur_rate,
  usum_net_com,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY usum_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_unearned_summary') }}
ORDER BY usum_code, valid_from
