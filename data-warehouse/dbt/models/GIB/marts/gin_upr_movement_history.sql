-- source: stg_gin_upr_movement  pk: upm_code
SELECT
  upm_code,
  upm_pol_batch_no,
  upm_pol_policy_no,
  upm_up_post_batch_no,
  upm_up_code,
  upm_unearned_prem,
  upm_unearned_direct,
  upm_unearned_treaty,
  upm_unearned_facrein,
  upm_unearned_facout,
  upm_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY upm_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_upr_movement') }}
ORDER BY upm_code, valid_from
