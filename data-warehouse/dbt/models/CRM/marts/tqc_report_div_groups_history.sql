-- source: stg_tqc_report_div_groups  pk: rdg_code
SELECT
  rdg_code,
  rdg_trg_code,
  rdg_div_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rdg_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_report_div_groups') }}
ORDER BY rdg_code, valid_from
