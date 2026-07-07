-- source: stg_gin_ofp_publia_sch  pk: ops_code
SELECT
  ops_code,
  ops_ipu_code,
  ops_liability_limit_amt,
  ops_limit_desc,
  ops_one_prd_amt,
  ops_itemno,
  ops_qr_code,
  ops_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ops_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_publia_sch') }}
ORDER BY ops_code, valid_from
