-- source: stg_gin_commission_pymts_temp  pk: copt_date
SELECT
  copt_date,
  copt_dr_ref_no,
  copt_cr_ref_no,
  copt_comm_amt,
  copt_whdtax_amt,
  copt_net_comm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY copt_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_commission_pymts_temp') }}
ORDER BY copt_date, valid_from
