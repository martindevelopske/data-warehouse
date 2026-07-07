-- source: stg_gin_deleted_endorsements  pk: de_code
SELECT
  de_code,
  de_pol_batch_no,
  de_pol_ren_endos_no,
  del_pol_policy_no,
  del_pol_del_user,
  del_pol_del_date,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY de_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_deleted_endorsements') }}
ORDER BY de_code, valid_from
