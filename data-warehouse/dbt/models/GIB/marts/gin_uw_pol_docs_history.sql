-- source: stg_gin_uw_pol_docs  pk: upd_code
SELECT
  upd_code,
  upd_dd_code,
  upd_dispatched,
  upd_pol_batch_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY upd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_uw_pol_docs') }}
ORDER BY upd_code, valid_from
