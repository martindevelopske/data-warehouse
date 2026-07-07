-- source: stg_tqc_agnt_created_clnts  pk: agntcc_prp_code
SELECT
  agntcc_prp_code,
  agntcc_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY agntcc_prp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_agnt_created_clnts') }}
ORDER BY agntcc_prp_code, valid_from
