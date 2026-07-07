-- source: stg_gin_ins_quots  pk: insq_code
SELECT
  insq_code,
  insq_quot_code,
  insq_agn_code,
  insq_premium,
  insq_comm_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY insq_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ins_quots') }}
ORDER BY insq_code, valid_from
