-- source: stg_cfc_ref_mismapped  pk: xcfcpolno
SELECT
  xcfcpolno,
  actualpolno,
  polno_new,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY xcfcpolno ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_cfc_ref_mismapped') }}
ORDER BY xcfcpolno, valid_from
