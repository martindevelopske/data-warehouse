-- source: stg_gin_print_policy  pk: prn_code
SELECT
  prn_code,
  prn_head,
  prn_wording,
  prn_sec_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prn_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_print_policy') }}
ORDER BY prn_code, valid_from
