-- source: stg_ik_trf_debtors  pk: trnno
SELECT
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
  rowno,
  otherref,
  agn_act_code,
  agn_code,
  agn_sht_desc,
  loaded,
  remarks,
  gis_mtran_no,
  surname,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY trnno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_trf_debtors') }}
ORDER BY trnno, valid_from
