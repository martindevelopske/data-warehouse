-- source: stg_gin_burg_excess  pk: bexe_code
SELECT
  bexe_code,
  bexe_ipu_code,
  bexe_excess_amt,
  bexe_excess_minimum,
  bexe_premises,
  bexe_sum_insured,
  bexe_qsr_code,
  bexe_qr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bexe_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_burg_excess') }}
ORDER BY bexe_code, valid_from
