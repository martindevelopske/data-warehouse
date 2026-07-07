-- source: stg_tqc_lead_dispositions  pk: ldd_code
SELECT
  ldd_code,
  ldd_name,
  ldd_description,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ldd_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_lead_dispositions') }}
ORDER BY ldd_code, valid_from
