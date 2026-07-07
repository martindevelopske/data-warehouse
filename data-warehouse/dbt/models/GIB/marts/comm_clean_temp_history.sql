-- source: stg_comm_clean_temp  pk: mtran_date
SELECT
  mtran_date,
  agn_name,
  mtran_net_amt,
  mtran_ref_no,
  mtran_commission,
  mtran_whtx,
  mtran_comm_payable,
  mtran_whtx_payable,
  mtran_settlement,
  mtran_balance,
  mtran_comm_paid,
  mtran_no,
  cop_comm_amt1,
  cop_whdtax_amt1,
  cop_comm_amt2,
  cop_whdtax_amt2,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtran_date ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_comm_clean_temp') }}
ORDER BY mtran_date, valid_from
