-- source: stg_debtors_balances_final4  pk: clnt_gar_id
SELECT
  clnt_gar_id,
  gar_code,
  gar_other_names,
  surname,
  gis_type,
  gis_code,
  gis_sht_desc,
  gis_other_names,
  gis_surname,
  txn_id,
  txn_dt,
  narrative,
  refno,
  other_ref,
  vchr_nmbr,
  bsc_prmm,
  bsc_prem_sttled,
  cmmssn,
  cmmssn_sttld,
  wthhldng_tx,
  wthhldng_tx_sttld,
  stmp_dty,
  stmp_dty_sttld,
  trnng_lvy,
  trnng_lvy_sttld,
  extrs,
  extra_sttled,
  settled,
  net_due,
  net_prem,
  loaded,
  remarks,
  gis_mtran_no,
  recid,
  gis_mtran_cr_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY clnt_gar_id ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_debtors_balances_final4') }}
ORDER BY clnt_gar_id, valid_from
