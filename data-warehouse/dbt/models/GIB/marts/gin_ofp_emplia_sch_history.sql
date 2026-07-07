-- source: stg_gin_ofp_emplia_sch  pk: oes_code
SELECT
  oes_code,
  oes_ipu_code,
  oes_limt_amt,
  oes_limit_desc,
  oes_qr_code,
  oes_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY oes_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ofp_emplia_sch') }}
ORDER BY oes_code, valid_from
