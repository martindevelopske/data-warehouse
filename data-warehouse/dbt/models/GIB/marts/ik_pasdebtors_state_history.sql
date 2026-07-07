-- source: stg_ik_pasdebtors_state  pk: t
SELECT
  t,
  cltcd,
  mtran_control_acc,
  mtran_date,
  mtran_tran_type,
  mtran_ref_no,
  mtran_dc,
  origamt,
  tlevy,
  sduty,
  extras,
  agtcom,
  whtax,
  phf,
  origdue,
  settled,
  cfbal,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY t ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_pasdebtors_state') }}
ORDER BY t, valid_from
