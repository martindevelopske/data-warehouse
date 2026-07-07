-- source: stg_gin_prem_receipt_instlmnts  pk: pri_code
SELECT
  pri_code,
  pri_trans_no,
  pri_amt,
  pri_instlmt_no,
  pri_prm_code,
  pri_pol_batch_no,
  pri_pol_policy_no,
  pri_comm_rate,
  pri_comm_amt,
  pri_agnt_code,
  pri_authorised,
  pri_authorised_by,
  pri_chk_comm_rate,
  pri_chk_comm_amt,
  pri_chk_agen_code,
  pri_prem_tax_rate,
  pri_prem_tax_amt,
  pri_paid_to_date,
  pri_comm_paid,
  pri_comm_paid_date,
  pri_whdtax_rate,
  pri_whdtax_amt,
  pri_prm_receipt_no,
  pri_prm_receipt_date,
  pri_drcr,
  pri_brn_code,
  pri_checked,
  pri_source,
  pri_endos_pol_batch_no,
  pri_agn_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pri_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_prem_receipt_instlmnts') }}
ORDER BY pri_code, valid_from
