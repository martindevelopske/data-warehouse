-- source: stg_gin_multi_agn_tbl  pk: mat_code
SELECT
  mat_code,
  mat_agn_code,
  mat_pol_batch_no,
  mat_com_date,
  mat_comm_balance,
  mat_comm_net_amt,
  mat_comm_settlement,
  mat_comm_agn_lvl,
  mat_comm_perc,
  mat_comm_whtax,
  mat_comm_amt,
  mat_cop_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mat_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_multi_agn_tbl') }}
ORDER BY mat_code, valid_from
