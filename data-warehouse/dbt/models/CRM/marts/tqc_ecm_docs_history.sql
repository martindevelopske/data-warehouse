-- source: stg_tqc_ecm_docs  pk: ed_code
SELECT
  ed_code,
  ed_sdt_code,
  ed_sht_desc,
  ed_desc,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ed_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_tqc_ecm_docs') }}
ORDER BY ed_code, valid_from
