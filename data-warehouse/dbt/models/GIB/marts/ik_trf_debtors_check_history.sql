-- source: stg_ik_trf_debtors_check  pk: rowno
SELECT
  rowno,
  trnno,
  shtdes,
  trndate,
  tob,
  dc,
  ty,
  policyno,
  endno,
  bc_amt,
  agtcom,
  whtax,
  sduty,
  tlevy,
  extras,
  settled,
  netdue,
  otherref,
  agn_act_code,
  agn_code,
  agn_sht_desc,
  loaded,
  remarks,
  gis_mtran_no,
  surname,
  othernames,
  gis_mtran_cr_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rowno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_trf_debtors_check') }}
ORDER BY rowno, valid_from
