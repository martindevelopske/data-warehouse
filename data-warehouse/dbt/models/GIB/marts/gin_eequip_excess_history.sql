-- source: stg_gin_eequip_excess  pk: eeq_code
SELECT
  eeq_code,
  eeq_ipu_code,
  eeq_excess_amt,
  eeq_excess_minimum,
  eeq_qr_code,
  eeq_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY eeq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_eequip_excess') }}
ORDER BY eeq_code, valid_from
