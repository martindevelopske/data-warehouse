-- source: stg_tqc_branch_printers  pk: brp_code
SELECT
  brp_code,
  brp_brn_code,
  brp_div_code,
  brp_printer_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY brp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_branch_printers') }}
ORDER BY brp_code, valid_from
