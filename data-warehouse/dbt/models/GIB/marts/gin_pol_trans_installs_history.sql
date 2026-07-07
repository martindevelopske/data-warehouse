-- source: stg_gin_pol_trans_installs  pk: ptins_code
SELECT
  ptins_code,
  ptins_pol_batch_no,
  ptins_install_no,
  ptins_install_amnt,
  ptins_due_date,
  ptins_mtran_no,
  ptins_cleared,
  ptins_cleared_date,
  ptins_cleared_by,
  ptins_coin_install_amnt,
  ptins_mtran_ref_no,
  ptins_net_amt,
  ptins_comm_amt,
  ptins_comm_paid,
  ptins_cr_mtran_no,
  ptins_interest_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ptins_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_trans_installs') }}
ORDER BY ptins_code, valid_from
