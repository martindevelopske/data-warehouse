-- source: stg_gin_comm_pymts_temp  pk: cpt_code
SELECT
  cpt_code,
  cpt_agn_sht_desc,
  cpt_agn_code,
  cpt_comm_amt,
  cpt_whdtax_amt,
  cpt_cr_mtran_no,
  cpt_dr_mtran_no,
  cpt_cr_ref_no,
  cpt_dr_ref_no,
  cpt_net_comm,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY cpt_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_comm_pymts_temp') }}
ORDER BY cpt_code, valid_from
