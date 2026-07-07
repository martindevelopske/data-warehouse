-- source: stg_gin_boil_excess  pk: boil_code
SELECT
  boil_code,
  boil_pol_batch_no,
  boil_excess_amt,
  boil_ipu_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY boil_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_boil_excess') }}
ORDER BY boil_code, valid_from
