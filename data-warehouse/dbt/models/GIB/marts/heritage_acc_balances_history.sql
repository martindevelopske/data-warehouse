-- source: stg_heritage_acc_balances  pk: recid
SELECT
  recid,
  clnt_gar_id,
  gar_code,
  gar_other_names,
  surname,
  gis_type,
  gis_code,
  gis_sht_desc,
  gis_other_names,
  gis_surname,
  txn_dt,
  narrative,
  refno,
  other_ref,
  vchr_nmbr,
  bsc_prm,
  cmmssn,
  wthhldng_tx,
  stmp_dty,
  trnng_lvy,
  extrs,
  settled,
  net_due,
  loaded,
  gis_mtran_no,
  remarks,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY recid ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_heritage_acc_balances') }}
ORDER BY recid, valid_from
