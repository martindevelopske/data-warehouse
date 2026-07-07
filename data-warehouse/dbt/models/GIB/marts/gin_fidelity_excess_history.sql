-- source: stg_gin_fidelity_excess  pk: fexe_code
SELECT
  fexe_code,
  fexe_ipu_code,
  fexe_excess_amt,
  fexe_excess_minimum,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY fexe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_fidelity_excess') }}
ORDER BY fexe_code, valid_from
