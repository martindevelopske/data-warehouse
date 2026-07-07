-- source: stg_gin_reconciliation_data  pk: rcln_code
SELECT
  rcln_code,
  rcln_agn_code,
  rcln_tran_type,
  rcln_ref,
  rcln_other_ref,
  rcln_amount,
  rcln_sd,
  rcln_tl,
  rcln_phfund,
  rcln_net_amnt,
  rcln_comm,
  rcln_whtx,
  rcln_reconcld,
  rcln_mtran_no,
  rcln_import_dt,
  rcln_duplicate,
  rcln_tran_dt,
  rcln_policy_no,
  rcln_paid_amt,
  rcln_clnt_name,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rcln_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_reconciliation_data') }}
ORDER BY rcln_code, valid_from
