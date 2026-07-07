-- source: stg_gin_travel_remmittance  pk: tr_code
SELECT
  tr_code,
  tr_rem_trans_no,
  tr_date,
  tr_prp_code,
  tr_pol_batch_no,
  tr_agn_code,
  tr_polc_cer_cert_no,
  tr_rct_no,
  tr_cur_code,
  tr_pcur_code,
  tr_gross_prem,
  tr_agn_comm,
  tr_vat_amt,
  tr_net_prem,
  tr_rein_prem,
  tr_own_comm,
  tr_own_prem,
  tr_rein_net_prem,
  tr_prein_net_prem,
  tr_actual_pymt_amt,
  tr_checked,
  tr_processed,
  tr_act_type,
  tr_pol_check_dt,
  tr_pcur_rate,
  tr_full_prem_paid,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY tr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_travel_remmittance') }}
ORDER BY tr_code, valid_from
