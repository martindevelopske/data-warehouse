-- source: stg_gin_renew_instrct  pk: ren_code
SELECT
  ren_code,
  ren_batch_no,
  ren_policy_no,
  ren_agn_code,
  ren_prp_code,
  ren_user,
  ren_status,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ren_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_renew_instrct') }}
ORDER BY ren_code, valid_from
