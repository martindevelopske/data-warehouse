-- source: stg_gin_pa_sch_excess  pk: paexc_code
SELECT
  paexc_code,
  paexc_ipu_code,
  paexc_excess_amt,
  paexc_excess_minimum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY paexc_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pa_sch_excess') }}
ORDER BY paexc_code, valid_from
