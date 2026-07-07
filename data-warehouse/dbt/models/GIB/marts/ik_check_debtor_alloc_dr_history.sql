-- source: stg_ik_check_debtor_alloc_dr  pk: mtranno
SELECT
  mtranno,
  ac,
  mtran_c_ac,
  trandate,
  tob,
  ourref,
  otherref,
  `policy/claim`,
  endno,
  origamt,
  netamt,
  settled,
  cfbal,
  mtran_narrations,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mtranno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_ik_check_debtor_alloc_dr') }}
ORDER BY mtranno, valid_from
