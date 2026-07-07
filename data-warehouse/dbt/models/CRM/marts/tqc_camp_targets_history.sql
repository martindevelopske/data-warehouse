-- source: stg_tqc_camp_targets  pk: cmt_code
SELECT
  cmt_code,
  cmt_acc_code,
  cmt_date,
  cmt_cmp_code,
  cmt_acc_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cmt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_camp_targets') }}
ORDER BY cmt_code, valid_from
